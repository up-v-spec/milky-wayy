# MILKY WAY Billing & Provider Architecture

## Merchant location and provider decision
The operator is based in Algeria. Stripe's published supported-country list does not include Algeria, so do not build the production merchant account around Stripe unless the business is later legally registered in a supported country. Paddle's supplier eligibility page excludes a defined list of restricted territories and does not list Algeria; its developer documentation supports global software sales and Merchant-of-Record tax handling. Final onboarding and payout eligibility remains subject to Paddle verification and approval.

Recommended primary provider: **Paddle Billing**.
- Merchant of Record for SaaS subscriptions and digital software.
- Global checkout, recurring subscriptions, tax/VAT handling, fraud and chargeback workflow.
- Published pay-as-you-go fee: 5% + $0.50 per checkout transaction; verify current pricing before launch.
- Do not use Lemon Squeezy for a new integration without checking current onboarding status; current support information is changing.
- Do not bypass country restrictions with false business details, borrowed accounts, VPNs, or a nominee.

## Database foundation deployed
Dedicated MILKY WAY billing tables, separate from the pre-existing application's public.subscriptions:
- mw_billing_customers
- mw_billing_subscriptions
- mw_billing_orders
- mw_billing_webhook_events

RLS is enabled. Authenticated users can only SELECT their own customer, subscription, and order records. Browser INSERT/UPDATE/DELETE grants are revoked. Webhook event records are not readable by end users. Server-side service role is required for billing writes.

## Required Paddle account setup
1. Create a Paddle account as a software/SaaS merchant using accurate legal and bank details. Complete business and identity verification.
2. Create a Sandbox first. Create products and recurring prices for Creator, Studio, and Enterprise. Record each price ID.
3. Create a restricted sandbox API key and a client-side token. Create a notification destination for the MILKY WAY webhook endpoint and copy its endpoint secret.
4. Configure these Supabase Edge Function secrets (never put API key or webhook secret in GitHub or browser code): PADDLE_API_KEY, PADDLE_CLIENT_TOKEN, PADDLE_WEBHOOK_SECRET, PADDLE_ENV=sandbox, PADDLE_PRICE_CREATOR, PADDLE_PRICE_STUDIO, PADDLE_PRICE_ENTERPRISE, MW_ALLOWED_ORIGINS.
5. Add the webhook URL in Paddle Notifications and subscribe at minimum to transaction.completed, transaction.payment_failed, subscription.created, subscription.updated, subscription.canceled.
6. Test successful checkout, declined payment, duplicate webhook delivery, forged signature, cancellation, renewal, upgrade/downgrade, refund and dispute in Sandbox. Only then request live approval and switch to live credentials.

## Non-negotiable billing security
- Never grant a plan because the browser says payment succeeded or redirects to a success URL.
- Verify Paddle webhook signatures against the raw request body using the notification endpoint secret before parsing or processing.
- Reject stale webhook timestamps; compare signatures in constant time.
- Store event IDs and process idempotently. Duplicate events must not grant credits twice.
- Resolve the MILKY WAY user from server-created checkout metadata; do not trust a user ID supplied directly by an arbitrary browser request.
- Derive plan entitlement from verified subscription state, not a client-editable profile field.
- Keep payment-card details entirely inside Paddle Checkout; never store PAN/CVV.
- Keep sandbox and live keys, price IDs, and webhooks strictly separated.
- Never expose service-role keys, Paddle API keys, webhook secrets, or provider credentials in client bundles or Git history.

## White-label policy
The MILKY WAY product UI, workspace, editor shell, project names, navigation, and generated customer-facing assets should carry MILKY WAY branding. Open-source components may be incorporated only where their licenses permit; preserve required copyright and license notices in distribution and About/Legal. Do not claim third-party components were authored in-house. Payment processors may display their legal checkout, descriptor, receipts, and compliance information where required.

## Release status
- Billing database schema and RLS foundation: deployed and verified.
- Paddle account, products, prices, API credentials, webhook destination: not yet supplied/created.
- Checkout UI, server-side checkout creation, verified webhook handler, subscription entitlement enforcement, customer portal and live payout test: not yet deployed.
- Real payments must remain disabled until all above tests pass.

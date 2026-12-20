# MILKY WAY Billing & Provider Architecture

## Payment provider decision
The operator is based in Algeria. Paddle's current supplier eligibility page lists restricted countries and does not include Algeria, but final onboarding and payout eligibility is subject to Paddle's approval and payout verification. Stripe's supported merchant-country list does not currently include Algeria.
- Recommended provider: Paddle Billing, subject to account approval.
- Merchant of Record for SaaS / digital software, recurring subscriptions, checkout, tax handling and adjustment workflow.
- Current published pay-as-you-go price: 5% + $0.50 per transaction; verify current pricing before launch.
- Paddle seller payouts are issued monthly. The published help article describes a minimum threshold of $100 (configurable), payment by the 15th, and wire transfer or Payoneer options. The payout currency list does not include DZD, so confirm bank/SWIFT acceptance and conversion charges directly with Paddle and your bank before relying on payouts.
- Never bypass country restrictions with false business details, borrowed accounts, VPNs or a nominee.

Official references:
- Supplier eligibility: https://www.paddle.com/help/start/intro-to-paddle/which-countries-are-supported-by-paddle
- Payouts: https://www.paddle.com/help/manage/get-paid/when-and-how-do-i-get-paid
- Payout currencies: https://www.paddle.com/help/manage/get-paid/can-i-be-paid-in-my-local-currency
- Identity verification: https://www.paddle.com/help/start/account-verification/what-is-identity-verification

## Deployed billing foundation
Dedicated MILKY WAY tables, separate from the other application's existing public.subscriptions:
- mw_billing_customers
- mw_billing_subscriptions
- mw_billing_orders
- mw_billing_webhook_events
- mw_billing_adjustments

RLS is enabled. Authenticated users can SELECT only their own customer, subscription, order and adjustment rows. Browser INSERT/UPDATE/DELETE grants are revoked. Webhook event rows are not readable by end users. Billing writes use the server-only Supabase service role.

## Deployed server endpoints
- Checkout: https://ztmjdtysyiplehjsjrev.supabase.co/functions/v1/paddle-checkout (JWT verification enabled). It accepts only an authenticated user's plan code and maps it to a server-side Paddle price ID; the browser cannot supply an arbitrary price or user ID.
- Webhook: https://ztmjdtysyiplehjsjrev.supabase.co/functions/v1/paddle-webhook (JWT verification disabled because Paddle does not send Supabase JWTs). The endpoint validates the Paddle-Signature HMAC against the raw body, checks the timestamp (300-second tolerance), compares signatures in constant time and deduplicates event IDs.
- Subscription entitlement is read from verified rows in mw_billing_subscriptions, not from client-editable fields.
- Adjustment events are recorded separately; refund status is not treated as final until Paddle approves it. Chargebacks are recorded as disputes.

The checkout UI and both server endpoints are deployed, but payment is not live. No Paddle account, API key, client token, plan price IDs or notification secret has been supplied/configured. The checkout endpoint therefore returns a controlled configuration error until Sandbox settings are present.

## Required Paddle Sandbox setup
1. Create a Paddle account as a software/SaaS seller using accurate identity, business and payout information. Complete onboarding verification.
2. Create a separate Sandbox account. Create recurring monthly products/prices for Creator, Studio and Enterprise. Save the three price IDs.
3. Create a restricted Sandbox API key with transaction-write permissions needed by this integration and a client-side token. Create a notification destination and copy its endpoint secret.
4. Add these secrets in Supabase Dashboard → Edge Functions → Secrets. Never put API keys or webhook secrets in GitHub or browser code:
   - PADDLE_API_KEY
   - PADDLE_CLIENT_TOKEN
   - PADDLE_WEBHOOK_SECRET
   - PADDLE_ENV=sandbox
   - PADDLE_PRICE_CREATOR
   - PADDLE_PRICE_STUDIO
   - PADDLE_PRICE_ENTERPRISE
   - MW_ALLOWED_ORIGINS (comma-separated exact website origins)
5. Register the webhook URL above in Paddle Notifications. Subscribe to transaction.completed, transaction.payment_failed, transaction.past_due, subscription.created, subscription.updated, subscription.canceled, subscription.paused, subscription.resumed, subscription.past_due, subscription.trialing, adjustment.created and adjustment.updated.
6. Test successful checkout, declined card, duplicate delivery, invalid signature, expired signature, subscription renewal/cancel/pause/resume, refund pending/approved/rejected, chargeback and chargeback reversal.
7. Only after tests and Paddle approval, create Live products/prices and separate Live API, token and notification secrets. Never reuse Sandbox credentials in Live.

## Initial usage-credit guardrails
The server-side atomic quota reservation is deployed. It serializes each account's reservation using a PostgreSQL advisory lock and checks rolling 24-hour usage before a generation is accepted.
- Free: 3 credits / 24 hours
- Creator: 10 credits / 24 hours
- Studio: 40 credits / 24 hours
- Enterprise: 150 credits / 24 hours
- Image generation: 1 credit
- 5-second Kling video generation: 10 credits
- ElevenLabs speech: 1 credit per up to 500 input characters

These are launch guardrails for Sandbox and margin testing, not finalized commercial promises. Align plan prices, model-specific credit costs, provider spend caps, abuse detection and refunds before public subscriptions.

## Non-negotiable billing security
- Never grant a plan because the browser says payment succeeded or redirects to a success URL.
- Verify Paddle webhook signatures against the raw request body before parsing.
- Reject stale webhook timestamps and compare signatures in constant time.
- Store event IDs and process idempotently; duplicate events must not grant credits twice.
- Resolve the MILKY WAY user from server-created checkout metadata or a previously verified Paddle customer mapping.
- Keep payment-card details entirely inside Paddle Checkout; never store PAN/CVV.
- Keep Sandbox and Live keys, price IDs and webhooks strictly separated.
- Never expose service-role keys, Paddle API keys or webhook secrets in client bundles or Git history.

## White-label policy
The MILKY WAY interface, navigation, tools, projects and workspace use MILKY WAY branding. Open-source components may be included only where their licenses permit; preserve required copyright and license notices in distribution and About/Legal. Do not claim third-party components were authored in-house. Payment processors may display their legal checkout, descriptor, receipts and compliance information where required.

## Remaining release gates
- Paddle seller approval, bank payout confirmation, products, secrets and live account: pending.
- Sandbox end-to-end checkout and webhook lifecycle testing: pending.
- Customer self-service billing portal, plan upgrade/downgrade flows and cancellation UI: pending.
- Production credit pricing, budgets and provider spend caps: pending.
- Independent security testing and legal/tax review: pending.

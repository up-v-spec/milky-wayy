# Security policy

## Reporting
Please do not publish exploitable vulnerabilities in public issues. Contact the project maintainers privately through the repository owner's GitHub security reporting feature.

## Development requirements
- Never commit secrets, access tokens, service-role keys or personal data.
- Keep privileged operations server-side.
- Apply Row Level Security to exposed database tables and ownership checks to every user-owned resource.
- Keep uploads private by default; validate file size, MIME type and file signature.
- Apply rate limits, quotas and job timeouts to resource-intensive operations.
- Review third-party code, model and dataset licenses before deployment.
- Rotate any credential that may have been exposed.

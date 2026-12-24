# Security and privacy notes

This project was built for a real community association and its data model includes fields that may contain sensitive personal information, such as national identification numbers, addresses, contact details, family-member information and bank-account details.

## Before using real data

- Never commit a database file, spreadsheet, member export, `.env` file, access token or production secret.
- Generate a unique `SECRET_KEY` for every environment.
- Set `DEBUG=False` in production.
- Restrict `ALLOWED_HOSTS`, `CORS_ALLOWED_ORIGINS` and `CSRF_TRUSTED_ORIGINS` to the required domains.
- Use HTTPS and a properly secured PostgreSQL deployment for production.
- Restrict staff and administrator access according to operational need.
- Review data minimisation, retention, access logging, backup protection and applicable privacy obligations with the association before processing real member information.
- Do not use the example development configuration as a production security baseline.

## Reporting a vulnerability

Do not publish real personal data or exploit details in public issues. Contact the maintainers of the original project privately through the upstream repository if you identify a security issue.

This document is a project-specific checklist, not a claim that the application has undergone a security audit or has been certified as compliant with any legal framework.

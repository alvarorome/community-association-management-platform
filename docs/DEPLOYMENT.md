# Deployment notes

The project separates a static-export Next.js frontend from a Django REST Framework backend.

## Backend

The backend contains a `build.sh` script for a hosted deployment workflow. Configure the following environment variables in the hosting provider:

- `SECRET_KEY`: unique generated Django secret.
- `DEBUG=False`.
- `ALLOWED_HOSTS`: comma-separated backend hostnames.
- `CORS_ALLOWED_ORIGINS`: comma-separated frontend origins, including the deployed Vercel URL.
- `CSRF_TRUSTED_ORIGINS`: trusted HTTPS origins where needed.
- `DATABASE_URL`: PostgreSQL connection URL for hosted deployments.

Do not reuse the example secret key or enable wildcard CORS for production.

## Frontend

The frontend is configured with `output: 'export'` in `next.config.mjs`, so it can be deployed as a static site. Set `NEXT_PUBLIC_API_BASE_URL` to the deployed backend API URL before running the production build. Because this is a `NEXT_PUBLIC_` variable, its value is embedded in the generated frontend bundle.

## Local smoke test

1. Start the backend and confirm `/api/schema/` responds.
2. Start the frontend and check that registration/login can reach the backend.
3. Test one representative flow for reservations, library loans, proposals and purchases.
4. Verify that staff-only screens and endpoints are restricted to administrator accounts.

The original production environment is not reproduced by this portfolio repository. Configure new services and credentials independently.


## Library catalogue initialization

The deployment build script does not import demo catalogue rows by default. Set `IMPORT_VALIDATION_CATALOG=true` only for a demo environment. For production, import only the inventory file approved by the association, using the `importar_libros` management command.

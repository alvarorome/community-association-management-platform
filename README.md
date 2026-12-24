# Community Association Management Platform

A full-stack web application developed collaboratively as part of the **Service-Learning (Aprendizaje y Servicio, APS) programme at Comillas ICAI**. The platform was built to support the day-to-day operations of a neighbourhood association in Tres Cantos, Spain, and is currently used by the association. The user-facing interface is in Spanish.

This repository is a personal portfolio presentation maintained by **Álvaro Rodríguez Mesa**. It documents the collaborative project and links to the original team repository; it does not claim that the application was developed individually.

<p align="center">
  <a href="https://proyecto-aps-ten.vercel.app/">Live application</a> ·
  <a href="https://github.com/jorgemartinb/Proyecto-APS">Original team repository</a>
</p>

## Project overview

The application centralises several services for association members and administrators in one web portal. Residents can access their profile, request community spaces, browse and borrow books, submit proposals and request purchases. Administrators can review membership applications and manage the association's requests.

## Main features

- **Authentication and user profiles:** account registration, login, JWT-based authentication, profile management and password changes.
- **Membership administration:** digital member records, membership status workflows, member applications and administrative management.
- **Room reservations:** calendar-based room booking, reservation requests, status tracking and recurring reservations.
- **Community library:** searchable book catalogue, book-loan requests, loan status tracking and administrative approval/return workflows.
- **Community proposals:** submission and tracking of proposals for the municipal plenary, including administrative status updates.
- **Purchase requests:** shared purchase-request list with approval, rejection and purchase-status management.
- **Administration dashboard:** consolidated view of pending reservations, membership requests, book loans, purchases and proposals.

## Application architecture

The frontend is a Next.js application built with React. It communicates with a Django REST Framework backend through a REST API. The backend separates the main business areas into Django applications and uses JWT authentication for protected operations.

<p align="center">
  <img src="docs/architecture.svg" alt="Architecture diagram showing the Next.js frontend, Django REST API and application modules" width="100%" />
</p>

### Technology stack

| Layer | Technologies |
|---|---|
| Frontend | Next.js 16, React 19, JavaScript, Tailwind CSS 4 |
| Backend | Python, Django 6, Django REST Framework |
| Authentication | JSON Web Tokens (SimpleJWT) |
| API documentation | drf-spectacular, OpenAPI, Swagger UI |
| Database | PostgreSQL when `DATABASE_URL` is configured; SQLite for local development |
| Database configuration | `dj-database-url`, environment-based `DATABASE_URL` |
| Frontend hosting setup | Static export compatible with Vercel |
| Backend hosting setup | Gunicorn and deployment build script for a platform such as Render |

## Repository structure

```text
.
├── backend/
│   ├── biblioteca/       # Book catalogue and loan workflows
│   ├── compras/          # Purchase requests and administration
│   ├── config/           # Django settings and URL routing
│   ├── plenos/           # Municipal plenary proposals
│   ├── reservas/         # Room reservations and recurrence
│   ├── usuarios/         # Accounts, profiles and membership management
│   ├── .env.example      # Local backend configuration template
│   ├── build.sh          # Backend deployment build script
│   └── requirements.txt  # Python dependencies
├── frontend/
│   ├── public/           # Static assets and association logo
│   ├── src/app/          # Next.js pages, components and auth context
│   ├── .env.example      # Frontend API URL template
│   └── package.json      # Node.js dependencies and scripts
├── docs/
│   ├── API_OVERVIEW.md
│   ├── DEPLOYMENT.md
│   ├── PROJECT_SCOPE.md
│   ├── architecture.md
│   ├── architecture.svg
│   └── architecture.png
├── CONTRIBUTORS.md
├── SECURITY.md
└── README.md
```

## Getting started

### Prerequisites

- Python version compatible with the Django version pinned in `backend/requirements.txt`.
- Node.js 20.9 or later and npm.
- Git.

### 1. Configure and run the backend

From the repository root:

```bash
cd backend
python -m venv .venv
```

Activate the virtual environment:

```bash
# Windows PowerShell
.venv\Scripts\Activate.ps1

# macOS / Linux
source .venv/bin/activate
```

Install Python dependencies and create your local environment file:

```bash
pip install -r requirements.txt
cp .env.example .env
```

On Windows PowerShell, use `Copy-Item .env.example .env` instead of `cp` if needed.

Generate a unique Django secret key:

```bash
python -c "from django.core.management.utils import get_random_secret_key; print(get_random_secret_key())"
```

Set the generated value as `SECRET_KEY` in `backend/.env`. Keep this file local; it must never be committed. The example configuration uses SQLite by default. To use PostgreSQL, set `DATABASE_URL` in the environment.

Apply migrations, optionally create an administrator account, and start Django:

```bash
python manage.py migrate
python manage.py createsuperuser
python manage.py runserver
```

The API will be available at `http://127.0.0.1:8000/api/`.

### 1.1 Importing the library catalogue (optional)

To load the included validation catalogue for a local demonstration:

```bash
python manage.py importar_libros --usar-listado-validacion
```

To import the association's approved Excel inventory instead:

```bash
python manage.py importar_libros "/path/to/approved-library-inventory.xlsx"
```

Do not use the validation catalogue as a substitute for the association's real inventory in production. The deployment build script only imports the validation catalogue when `IMPORT_VALIDATION_CATALOG=true` is explicitly set.

### 2. Configure and run the frontend

Open a second terminal from the repository root:

```bash
cd frontend
npm ci
```

Create the frontend environment file:

```bash
cp .env.example .env.local
```

For Windows PowerShell:

```powershell
Copy-Item .env.example .env.local
```

The local example points to the Django API at `http://127.0.0.1:8000/api`. Start the frontend:

```bash
npm run dev
```

Open `http://localhost:3000` in your browser.

> `NEXT_PUBLIC_API_BASE_URL` is embedded into the frontend at build time. For a deployed frontend, set it to the public backend API URL before building the static export.

## API documentation

When the backend is running, the OpenAPI schema and Swagger UI are available at:

- OpenAPI schema: `http://127.0.0.1:8000/api/schema/`
- Swagger UI: `http://127.0.0.1:8000/api/docs/`

See [docs/API_OVERVIEW.md](docs/API_OVERVIEW.md) for a high-level endpoint map.

## Testing and quality checks

Run the backend test suite from the `backend/` directory:

```bash
python manage.py test
```

Run the frontend lint and production build from `frontend/`:

```bash
npm run lint
npm run build
```

The source repository contains Django tests for user management, reservations, the library and loans, purchase requests, and plenary proposals. The commands above should be run in an environment with the project dependencies installed.

## Deployment notes

The original project includes a Vercel-compatible static frontend setup and a backend build script intended for a hosted Django deployment. See [docs/DEPLOYMENT.md](docs/DEPLOYMENT.md) before deploying your own copy. A production deployment must use a unique secret key, `DEBUG=False`, explicit allowed hosts, and restricted CORS origins.

## Data, privacy and security

The application schema supports member information, including identity, contact, family and bank-account fields. **Do not commit real member records, database exports, spreadsheets, `.env` files, API keys or production credentials.** This portfolio repository contains application code, not the association's production database.

The code is provided as an academic portfolio project. It should not be treated as a security or legal compliance certification for processing personal data. Review [SECURITY.md](SECURITY.md) before running or deploying it with real users.

## Team and attribution

This was a collaborative Service-Learning project developed with a neighbourhood association in Tres Cantos. This personal portfolio copy is maintained by Álvaro Rodríguez Mesa. The original team repository and its commit history remain the source of truth for project history and contributor-level attribution:

- [Original team repository](https://github.com/jorgemartinb/Proyecto-APS)
- [Live application](https://proyecto-aps-ten.vercel.app/)

See [CONTRIBUTORS.md](CONTRIBUTORS.md) for the attribution note. No individual contribution breakdown is inferred from the ZIP export because it did not include Git history.

## License

No license has been added to this portfolio copy. The project was developed collaboratively; agree on the licensing terms with the original team before granting third parties permission to reuse or redistribute the code.

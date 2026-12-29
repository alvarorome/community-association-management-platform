<div align="center">

<img src="frontend/public/logo_aps.jpeg" width="150" alt="Community association project logo" />

# Community Association Management Platform

### A full-stack digital platform for neighbourhood services and community administration

![Next.js](https://img.shields.io/badge/Next.js-16-000000?logo=next.js&logoColor=white)
![React](https://img.shields.io/badge/React-19-61DAFB?logo=react&logoColor=black)
![Django](https://img.shields.io/badge/Django-6-092E20?logo=django&logoColor=white)
![PostgreSQL](https://img.shields.io/badge/PostgreSQL-336791?logo=postgresql&logoColor=white)

**Service-Learning Programme · Comillas ICAI · Tres Cantos, Spain**

<a href="https://proyecto-aps-ten.vercel.app/"><img src="https://img.shields.io/badge/Live%20Application-Open%20the%20platform-0F766E?style=for-the-badge&logo=vercel&logoColor=white" alt="Open live application"></a>

</div>

---

## Overview

A collaborative full-stack web application developed as part of the **Service-Learning (Aprendizaje y Servicio, APS) programme at Comillas ICAI**. The platform supports the day-to-day operations of a neighbourhood association in Tres Cantos, Spain, and is currently used by the association. The user-facing interface is in Spanish.

The application centralises member services and administrative workflows in one portal, including room reservations, library loans, community proposals and purchase requests.

## Platform & Architecture

<p align="center">
  <a href="docs/architecture.png"><img src="docs/architecture.png" width="100%" alt="Community Association Platform architecture: Next.js frontend, Django REST API and domain-specific backend modules" /></a>
</p>

**Try the live application:** [proyecto-aps-ten.vercel.app](https://proyecto-aps-ten.vercel.app/)  
**Original collaborative repository:** [jorgemartinb/Proyecto-APS](https://github.com/jorgemartinb/Proyecto-APS)

## Main Capabilities

| Module | Member-facing workflow | Administrative workflow |
|---|---|---|
| **Membership & profiles** | Registration, login and profile management | Review membership applications and maintain the member register |
| **Room reservations** | Calendar-based requests and reservation status | Review, manage and track reservations |
| **Community library** | Search catalogue and request book loans | Manage catalogue, approvals, handovers and returns |
| **Community proposals** | Submit proposals for the municipal plenary | Review proposals and update their status |
| **Purchase requests** | Submit and track requests | Approve, reject and close requests |
| **Administration dashboard** | — | Consolidated view of pending workflows |

## Technology Stack

| Layer | Technologies |
|---|---|
| Frontend | Next.js 16, React 19, JavaScript, Tailwind CSS 4 |
| Backend | Python, Django 6, Django REST Framework |
| Authentication | JSON Web Tokens (SimpleJWT) |
| API documentation | drf-spectacular, OpenAPI, Swagger UI |
| Database | PostgreSQL when `DATABASE_URL` is configured; SQLite for local development |
| Frontend hosting setup | Static export compatible with Vercel |
| Backend hosting setup | Gunicorn and deployment build script for a platform such as Render |

## Repository Structure

```text
.
├── backend/
│   ├── biblioteca/       # Book catalogue and loan workflows
│   ├── compras/          # Purchase requests and administration
│   ├── config/           # Django settings and URL routing
│   ├── plenos/           # Municipal plenary proposals
│   ├── reservas/         # Room reservations and recurrence
│   ├── usuarios/         # Accounts, profiles and membership management
│   ├── .env.example
│   ├── build.sh
│   └── requirements.txt
├── frontend/
│   ├── public/
│   ├── src/app/          # Next.js pages, components and auth context
│   ├── .env.example
│   └── package.json
├── docs/
│   ├── API_OVERVIEW.md
│   ├── DEPLOYMENT.md
│   ├── PROJECT_SCOPE.md
│   ├── architecture.md
│   ├── architecture.png
│   └── architecture.svg
├── CONTRIBUTORS.md
├── SECURITY.md
└── README.md
```

## Getting Started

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

Activate the environment:

```bash
# Windows PowerShell
.venv\Scripts\Activate.ps1

# macOS / Linux
source .venv/bin/activate
```

Install dependencies and create the local environment file:

```bash
pip install -r requirements.txt
cp .env.example .env
```

For Windows PowerShell, use `Copy-Item .env.example .env` if needed. Generate a unique Django secret key:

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

### 2. Configure and run the frontend

Open a second terminal from the repository root:

```bash
cd frontend
npm ci
cp .env.example .env.local
npm run dev
```

For Windows PowerShell, use `Copy-Item .env.example .env.local`. The local example points to the Django API at `http://127.0.0.1:8000/api`. The frontend runs at `http://localhost:3000`.

> `NEXT_PUBLIC_API_BASE_URL` is embedded into the frontend at build time. For a deployed frontend, set it to the public backend API URL before building the static export.

## API Documentation & Quality Checks

When the backend is running:

- OpenAPI schema: `http://127.0.0.1:8000/api/schema/`
- Swagger UI: `http://127.0.0.1:8000/api/docs/`

Run the backend tests from `backend/`:

```bash
python manage.py test
```

Run frontend linting and a production build from `frontend/`:

```bash
npm run lint
npm run build
```

The source repository contains Django tests for user management, reservations, the library and loans, purchase requests, and plenary proposals.

## Deployment Notes

The original project includes a Vercel-compatible static frontend setup and a backend build script intended for a hosted Django deployment. See [`docs/DEPLOYMENT.md`](docs/DEPLOYMENT.md) before deploying another copy.

A production deployment must use a unique secret key, `DEBUG=False`, explicit allowed hosts and restricted CORS origins.

## Data Privacy & Security

The application schema supports member information, including identity, contact, family and bank-account fields. **Do not commit real member records, database exports, spreadsheets, `.env` files, API keys or production credentials.** This portfolio repository contains application code, not the association's production database.

This academic project should not be treated as a security or legal-compliance certification for processing personal data. Review [`SECURITY.md`](SECURITY.md) before running or deploying it with real users.

## Team & Attribution

This was a collaborative Service-Learning project developed with a neighbourhood association in Tres Cantos. This personal portfolio copy is maintained by Álvaro Rodríguez Mesa. The original team repository and its commit history remain the source of truth for project history and contributor-level attribution:

- [Original team repository](https://github.com/jorgemartinb/Proyecto-APS)
- [Live application](https://proyecto-aps-ten.vercel.app/)

See [`CONTRIBUTORS.md`](CONTRIBUTORS.md) for the attribution note. No individual contribution breakdown is inferred from the ZIP export because it did not include Git history.

## Licence

No licence has been added to this portfolio copy. The project was developed collaboratively; agree on licensing terms with the original team before granting third parties permission to reuse or redistribute the code.

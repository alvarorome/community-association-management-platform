# API overview

The backend exposes a Django REST Framework API under `/api/`. JWT authentication is provided by Django REST Framework SimpleJWT. The exact request and response schemas are available through the generated OpenAPI schema and Swagger UI when the backend is running.

| Area | Main routes | Purpose |
|---|---|---|
| Authentication | `/auth/register/`, `/auth/login/`, `/auth/token/refresh/`, `/auth/logout/` | Account creation and JWT session management |
| User profile | `/user/profile/`, `/user/password-change/`, `/user/request-baja/` | Profile, password and membership-related user actions |
| Administration | `/admin/users/`, `/admin/users/<id>/` | Member register and administrative user management |
| Reservations | `/reservations/`, `/reservations/<id>/` | Room reservation requests and status changes |
| Library | `/libros/`, `/prestamos/libros/solicitar/`, `/prestamos/libros/mios/` | Catalogue and user book-loan requests |
| Library administration | `/admin/prestamos/libros/` and action routes | Approve, reject, lend and return books |
| Plenary proposals | `/propuestas/`, `/propuestas/<id>/` | Submit and manage proposals |
| Purchases | `/compras/`, `/compras/<id>/` | Submit and track purchase requests |
| Purchase administration | `/admin/compras/<id>/.../` | Approve, reject and mark purchases as completed |

## Interactive API documentation

- OpenAPI schema: `/api/schema/`
- Swagger UI: `/api/docs/`

Permissions differ by route. Administrative endpoints require staff privileges, while profile, reservation, loan, proposal and purchase operations have their own authentication and ownership rules. Consult the serializers and views for exact behaviour.

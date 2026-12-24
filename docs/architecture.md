# Architecture

The frontend is a Next.js static-export application built with React. It sends HTTP requests to a Django REST Framework API. The backend separates domain logic into Django applications for users, room reservations, the library, plenary proposals and purchase requests. JWT authentication protects user and administrator workflows.

The application uses SQLite for local development. Hosted environments can use PostgreSQL through `DATABASE_URL`.

See [architecture.svg](architecture.svg) for the diagram embedded in the main README.

# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

DRR (Domain Renewal Reminder) is a full-stack application for tracking domain and SSL certificate expiration dates with Slack integration for notifications. The application uses a Dockerized architecture with three main services:

- **MySQL 8.0** database for persistent storage
- **FastAPI backend** (Python 3.11) with SQLAlchemy ORM and Alembic migrations
- **React + Vite frontend** (Tailwind CSS, shadcn/ui components) served at port 3000
- **PWA** for for push notifications and use on mobile

## Development Environment

### Running the Stack Locally

```bash
# Build and start all services
docker compose up --build

# Stop services
docker compose down

# Reset database (removes all data)
docker compose down -v
```

Frontend: http://localhost:3000
PWA: http://localhost:3000/pwa
Backend API docs: http://localhost:8000/docs

### Environment Setup

Copy `.env.example` to `.env` in the project root and configure:
- Database credentials: `DB_ROOT_PASSWORD`, `DB_NAME`, `DB_USER`, `DB_PASSWORD`
- JWT secret: `JWT_SECRET`
- Frontend URL: `FRONTEND_URL` (defaults to http://localhost:3000)

### Running Tests

```bash
# Run backend tests (inside backend container or with pytest)
docker exec drr-backend pytest backend/tests/

# Run specific test
docker exec drr-backend pytest backend/tests/test_domain_service.py
```

### Frontend Development

```bash
# Install dependencies
npm install

# Development server (if running outside Docker)
npm run dev

# Build for production
npm run build
```

## Architecture

### Backend Structure

The backend follows a layered architecture:

- **`app/main.py`**: FastAPI application entrypoint with CORS, router registration, and database initialization lifecycle
- **`app/routers/`**: API endpoints organized by domain (auth, domain, ssl, pricing, contact, notification, slack, hotwire, pwa, users, public)
- **`app/models/`**: SQLAlchemy ORM models (Domain, User, Pricing, UserDomain, Partner, Contact, Slack, SlackChannel, SlackIntegration)
- **`app/schemas/`**: Pydantic schemas for request/response validation
- **`app/services/`**: Business logic layer (domain, ssl_service, pricing, notification, slack, user, hot_wire)
- **`app/database/`**: Database connection (`database.py`), initialization, and seeding (`seed.py`)
- **`app/config/`**: Configuration management (`env.py`, `database.py`, `email.py`)
- **`app/migrations/`**: Alembic migration scripts for schema changes
- **`app/tasks/`**: Background jobs (e.g., `domain_notifications.py` for scheduled Slack notifications)

### Database Initialization Flow

On startup (`main.py` lifespan):
1. `ensure_database_exists()`: Creates database if missing
2. `database_has_tables()`: Checks if schema exists
3. If fresh database: `create_database_and_tables()` then `seed_database()` (DEV only)
4. If existing database: `run_migrations()` to update schema

### Frontend Structure

- **`frontend/app/src/`**: React application source
- **`frontend/app/components/`**: UI components organized by feature:
  - `auth/`: Authentication flows (SignIn, SignUp, ForgotPassword, ResetPassword, VerifyEmail)
  - `dashboard/`: Main dashboard and sidebar
  - `domains/`: Domain management (AddDomain, CheckDomain, DomainMonitor)
  - `channels/`: Notification channels (Slack, Discord, Telegram, Signal, Contacts)
  - `cart/`: Shopping cart and checkout
  - `account/`: User account management
  - `ui/`: shadcn/ui reusable components (button, card, checkbox, scroll-area, separator, alert)
- **`frontend/app/context/`**: React context providers (CartContext)
- **`frontend/vite.config.mjs`**: Vite configuration with API proxy to backend

### API Proxy Configuration

The frontend proxies `/api` requests to the backend. In Docker, this uses the internal network:
- Development: `VITE_API_URL=http://backend:8000` (container-to-container)
- Local: Vite dev server proxies `/api` to `http://localhost:8000`

### Database Migrations

Migrations are managed with Alembic:

```bash
# Run migrations (executed automatically on startup if tables exist)
docker exec drr-backend python -m alembic upgrade head

# Create new migration
docker exec drr-backend python -m alembic revision --autogenerate -m "description"
```

Configuration: `backend/app/alembic.ini`
Migration scripts: `backend/app/migrations/versions/`

### Scheduled Tasks

Domain/SSL expiration notifications are scheduled externally (cron):

```bash
# Run notification check manually
docker exec drr-backend python -m app.tasks.domain_notifications
```

The task queries domains expiring in 30, 14, 7, 3, 1, or 0 days and sends Slack notifications to configured channels.

## Production Deployment

Production uses `docker-compose.prod.yml` with Caddy reverse proxy for HTTPS:

- Set `ENVIRONMENT=PROD` in `.env`
- Configure Caddy domains: `CADDY_PRIMARY_DOMAIN`, `CADDY_API_DOMAIN`, `CADDY_ACME_EMAIL`
- Caddy automatically obtains and renews Let's Encrypt certificates

Deploy script: `deploy/deploy.sh` (executed by GitHub Actions)

See `deploy/README.md` for full deployment details.

## Key Conventions

### Backend
- All routers use `/api` prefix
- Async/await pattern throughout (AsyncSession, create_async_engine)
- Database session via dependency injection: `get_db()` generator
- Environment variables loaded via `app/config/env.py` (`load_project_env()`)
- All models must be imported in `app/models/__init__.py` for SQLAlchemy discovery

### Frontend
- Path alias: `@` maps to `frontend/app/`
- Tailwind CSS for styling with shadcn/ui components
- React Router for navigation
- API calls proxy through Vite dev server to backend

### Docker
- Backend runs on port 8000 with hot reload
- Frontend runs on port 3000 with HMR
- Database persists to `mysql_data` named volume
- PWA static files mounted from `./PWA` directory

## Common Commands

```bash
# View logs
docker logs drr-frontend
docker logs drr-backend
docker logs drr-mysql

# Access container shell
docker exec -it drr-frontend sh
docker exec -it drr-backend bash

# Inspect container
docker inspect drr-frontend | grep IPAddress

# Database access
docker exec -it drr-mysql mysql -u root -p

# Restart specific service
docker compose restart backend
```

## Important Notes

- Database seeding only runs in DEV environment on fresh databases
- Migrations run automatically on startup if tables already exist
- Frontend HMR configured for Docker with polling (handles volume mount delays)
- Slack integration requires bot token and user-specific channel configuration
- PWA static assets served from `/pwa` route (requires `PWA_STATIC_DIR` or `./PWA` directory)

# FastAPI + React Stub Application - Project Overview

## What is This?

A **production-ready template** for building full-stack web applications using:
- **Backend**: FastAPI (Python) with async SQLAlchemy
- **Frontend**: React (JavaScript) with Vite
- **Database**: MySQL 8.0
- **Infrastructure**: Docker, Docker Compose, Caddy reverse proxy
- **CI/CD**: GitHub Actions

## What's Included?

### ✅ Complete Backend Infrastructure

- **FastAPI Application** (`backend/app/main.py`)
  - Async/await support throughout
  - CORS middleware configured
  - Environment-based configuration (DEV/PROD)
  - Automatic startup lifecycle management

- **Database Layer**
  - SQLAlchemy async ORM
  - MySQL connection with aiomysql
  - Session management with dependency injection
  - Automatic database creation

- **Migrations System**
  - Alembic fully configured
  - Automatic migrations on startup
  - Migration history tracking
  - Environment-aware (auto-run in existing DBs)

- **Sample Code**
  - User model with authentication fields
  - Health check endpoint
  - Database initialization logic

- **Testing Framework**
  - Pytest configured with async support
  - Example test files (health check, database tests)
  - Test fixtures for database and HTTP client
  - Coverage reporting support

### ✅ Complete Frontend Infrastructure

- **React 18 Application**
  - Vite for fast development
  - Hot Module Replacement (HMR)
  - API proxy configuration
  - Sample App with backend connection test

- **Development Tools**
  - ESLint ready (can be added)
  - CSS modules support
  - Asset handling
  - Production build configuration

### ✅ Docker Infrastructure

- **Development Setup** (`docker-compose.yml`)
  - MySQL 8.0 with health checks
  - Backend with hot reload
  - Frontend with HMR
  - Shared network for inter-container communication
  - Volume mounts for live code updates

- **Production Setup** (`docker-compose.prod.yml`)
  - Optimized production builds
  - Caddy reverse proxy
  - Automatic HTTPS with Let's Encrypt
  - No exposed ports except 80/443

### ✅ CI/CD Pipeline

- **GitHub Actions Workflow** (`.github/workflows/ci-cd.yml`)
  - Backend test execution
  - Frontend build validation
  - Docker configuration validation
  - Automatic deployment to production
  - Branch-based workflow (main/production)

- **Deployment Script** (`deploy/deploy.sh`)
  - Environment detection
  - Automatic port conflict checking
  - Rolling deployment
  - Migration execution
  - Logging and error handling

### ✅ Documentation

- **README.md**: Complete project documentation
- **GETTING-STARTED.md**: Step-by-step setup guide
- **CLAUDE.md**: Instructions for Claude Code AI assistant
- **AGENTS.md**: AI agent usage patterns
- **AUTOMATIC-MIGRATIONS-SETUP.md**: Migration system details

### ✅ Configuration

- **Environment Variables** (`.env.example`)
  - Database credentials
  - Application secrets
  - Production domains
  - Feature flags

- **Claude Code Configuration** (`.claude/`)
  - Agent definitions
  - Project-specific rules
  - Development guidelines

## What's NOT Included (By Design)

This is a **minimal stub**, so the following are intentionally omitted:

- ❌ Authentication/Authorization (fastapi-users is in requirements but not configured)
- ❌ Email sending
- ❌ File uploads
- ❌ Payment processing
- ❌ Admin panel
- ❌ Logging infrastructure
- ❌ Monitoring/metrics
- ❌ Rate limiting
- ❌ Caching layer

These can be added as needed for your specific application.

## Directory Structure

```
FastAPI_React/
├── .claude/                    # Claude Code configuration
│   ├── agents/                 # AI agent definitions
│   └── config.json
├── .github/
│   └── workflows/
│       └── ci-cd.yml          # GitHub Actions pipeline
├── backend/
│   ├── app/
│   │   ├── config/            # Configuration modules
│   │   │   ├── __init__.py
│   │   │   ├── database.py    # SQLAlchemy Base
│   │   │   └── env.py         # Environment loading
│   │   ├── database/          # Database utilities
│   │   │   ├── __init__.py
│   │   │   └── database.py    # Connection, sessions
│   │   ├── migrations/        # Alembic migrations
│   │   │   ├── versions/      # Migration files
│   │   │   ├── env.py         # Migration environment
│   │   │   └── script.py.mako # Migration template
│   │   ├── models/            # SQLAlchemy models
│   │   │   ├── __init__.py
│   │   │   └── users.py       # Sample User model
│   │   ├── routers/           # API endpoints
│   │   │   ├── __init__.py
│   │   │   └── health.py      # Health check
│   │   ├── schemas/           # Pydantic schemas (empty)
│   │   ├── services/          # Business logic (empty)
│   │   ├── alembic.ini        # Alembic configuration
│   │   └── main.py            # FastAPI application
│   ├── tests/                 # Pytest test suite
│   │   ├── __init__.py
│   │   ├── conftest.py        # Test fixtures
│   │   ├── test_health.py     # Health endpoint tests
│   │   └── test_example.py    # Example tests
│   ├── pytest.ini             # Pytest configuration
│   ├── Dockerfile             # Development Dockerfile
│   └── requirements.txt       # Python dependencies
├── deploy/
│   └── deploy.sh              # Production deployment script
├── docker/
│   └── caddy/
│       └── Caddyfile          # Reverse proxy configuration
├── frontend/
│   ├── src/
│   │   ├── App.css            # App styles
│   │   ├── App.jsx            # Main component
│   │   ├── index.css          # Global styles
│   │   └── main.jsx           # React entry point
│   ├── Dockerfile             # Development Dockerfile
│   ├── Dockerfile.prod        # Production Dockerfile
│   ├── index.html             # HTML template
│   ├── package.json           # Node dependencies
│   └── vite.config.js         # Vite configuration
├── .env.example               # Environment template
├── .gitignore                 # Git ignore rules
├── AGENTS.md                  # AI agent patterns
├── AUTOMATIC-MIGRATIONS-SETUP.md  # Migration docs
├── CLAUDE.md                  # Claude Code instructions
├── docker-compose.prod.yml    # Production Docker setup
├── docker-compose.yml         # Development Docker setup
├── GETTING-STARTED.md         # Setup guide
├── PROJECT-OVERVIEW.md        # This file
├── README.md                  # Main documentation
└── start.sh                   # Quick start script
```

## Quick Start

```bash
cd D:\_python\FastAPI_React

# Option 1: Use start script
./start.sh

# Option 2: Manual start
docker compose up --build
```

**Access**:
- Frontend: http://localhost:3000
- Backend: http://localhost:8000
- API Docs: http://localhost:8000/docs

## Technology Stack

### Backend
- **FastAPI** 0.110.0 - Modern Python web framework
- **SQLAlchemy** 2.0.29 - Async ORM
- **Alembic** 1.13.1 - Database migrations
- **PyMySQL** 1.1.0 - MySQL driver
- **aiomysql** - Async MySQL support
- **Pydantic** 2.8.2 - Data validation
- **fastapi-users** 14.0.1 - Authentication framework (not configured)
- **python-dotenv** 1.0.1 - Environment variables
- **cryptography** 41.0.5 - Encryption utilities

### Frontend
- **React** 18.2.0 - UI library
- **Vite** 5.0.8 - Build tool
- **React Router** 6.20.0 - Routing (dependency only, not configured)

### Infrastructure
- **MySQL** 8.0 - Database
- **Docker** - Containerization
- **Docker Compose** - Multi-container orchestration
- **Caddy** 2.8 - Reverse proxy (production)
- **GitHub Actions** - CI/CD

## Use Cases

This stub is perfect for:

✅ Starting a new SaaS application
✅ Building an internal tool
✅ Creating a REST API with frontend
✅ Prototyping ideas quickly
✅ Learning FastAPI + React
✅ Setting up production infrastructure
✅ Creating microservices

## Customization Points

### Easy Customizations

1. **Add New Models**: Create in `backend/app/models/`
2. **Add API Endpoints**: Create in `backend/app/routers/`
3. **Add React Components**: Create in `frontend/src/components/`
4. **Add Middleware**: Modify `backend/app/main.py`
5. **Add Environment Variables**: Update `.env.example`

### Medium Customizations

1. **Enable Authentication**: Configure fastapi-users
2. **Add Email**: Install and configure fastapi-mail
3. **Expand Tests**: Add more test coverage for your endpoints
4. **Add Logging**: Configure Python logging
5. **Add Caching**: Integrate Redis

### Advanced Customizations

1. **Multi-tenancy**: Add tenant models and middleware
2. **WebSockets**: Add WebSocket endpoints
3. **Background Tasks**: Configure Celery
4. **Message Queue**: Integrate RabbitMQ/Redis
5. **Microservices**: Split into multiple services

## Production Readiness

### What's Production-Ready

✅ Docker containerization
✅ Environment-based configuration
✅ Database migrations
✅ HTTPS with automatic certificates
✅ Health check endpoints
✅ CI/CD pipeline
✅ Deployment automation

### What Needs Configuration for Production

⚠️ Database backups
⚠️ Monitoring/alerting
⚠️ Log aggregation
⚠️ Error tracking (Sentry)
⚠️ Performance monitoring
⚠️ Rate limiting
⚠️ Security headers
⚠️ CSRF protection

## Maintenance

### Regular Tasks

- Update dependencies monthly
- Review and merge dependabot PRs
- Monitor database size
- Review logs for errors
- Update SSL certificates (automatic with Caddy)

### Upgrading

```bash
# Update backend dependencies
docker exec app-backend pip install -U -r requirements.txt

# Update frontend dependencies
docker exec app-frontend npm update

# Rebuild containers
docker compose up --build
```

## Support & Resources

- **FastAPI**: https://fastapi.tiangolo.com/
- **React**: https://react.dev/
- **SQLAlchemy**: https://docs.sqlalchemy.org/
- **Alembic**: https://alembic.sqlalchemy.org/
- **Docker**: https://docs.docker.com/
- **Vite**: https://vitejs.dev/

## License

This stub application is provided as-is for use in your projects.

## Credits

Based on best practices from the FastAPI and React communities.

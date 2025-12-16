# FastAPI + React Application Stub

A minimal, production-ready template for building full-stack applications with FastAPI (Python) backend and React (JavaScript) frontend.

## Features

- **Backend (FastAPI)**:
  - FastAPI with async/await support
  - SQLAlchemy ORM with async MySQL support
  - Alembic database migrations
  - Docker containerization
  - Environment-based configuration
  - Health check endpoint

- **Frontend (React + Vite)**:
  - React 18 with Vite for fast development
  - Hot Module Replacement (HMR)
  - API proxy configuration
  - Docker containerization

- **Infrastructure**:
  - Docker Compose for local development
  - Production Docker setup with Caddy reverse proxy
  - Automatic HTTPS with Let's Encrypt
  - CI/CD pipeline with GitHub Actions
  - Automatic database migrations on startup

## Quick Start

### Prerequisites

- Docker and Docker Compose
- Git

### Local Development

1. **Clone the repository**:
   ```bash
   git clone <your-repo-url>
   cd FastAPI_React
   ```

2. **Configure environment**:
   ```bash
   cp .env.example .env
   # Edit .env with your configuration
   ```

3. **Start the application**:
   ```bash
   docker compose up --build
   ```

4. **Access the application**:
   - Frontend: http://localhost:3000
   - Backend API: http://localhost:8000
   - API Documentation: http://localhost:8000/docs

### Project Structure

```
FastAPI_React/
├── backend/                # Python FastAPI backend
│   ├── app/
│   │   ├── config/        # Configuration modules
│   │   ├── database/      # Database connection
│   │   ├── migrations/    # Alembic migrations
│   │   ├── models/        # SQLAlchemy models
│   │   ├── routers/       # API endpoints
│   │   ├── schemas/       # Pydantic schemas
│   │   ├── services/      # Business logic
│   │   └── main.py        # FastAPI application
│   ├── Dockerfile
│   └── requirements.txt
├── frontend/               # React frontend
│   ├── src/
│   │   ├── App.jsx        # Main component
│   │   └── main.jsx       # Entry point
│   ├── Dockerfile
│   ├── Dockerfile.prod    # Production build
│   └── package.json
├── docker/
│   └── caddy/             # Reverse proxy config
├── deploy/
│   └── deploy.sh          # Deployment script
├── .github/
│   └── workflows/         # CI/CD pipelines
├── docker-compose.yml      # Development setup
├── docker-compose.prod.yml # Production setup
└── .env.example           # Environment template
```

## Database Migrations

### Create a new migration:

```bash
docker exec app-backend bash -c "cd /backend/app && python -m alembic revision --autogenerate -m 'description'"
```

Migration files are named with format: `YYMMDDHHmm_description.py` (e.g., `2501151430_add_user_table.py`)

### Run migrations manually:

```bash
docker exec app-backend bash -c "cd /backend/app && python -m alembic upgrade head"
```

**Note**: Migrations run automatically on application startup.

## Development

### Backend Development

The backend uses hot reload in development mode. Any changes to Python files will automatically restart the server.

**Add a new API endpoint**:

1. Create a router in `backend/app/routers/`
2. Import and include it in `backend/app/main.py`
3. Access at `http://localhost:8000/api/your-endpoint`

### Frontend Development

The frontend uses Vite's HMR for instant updates.

**Add a new component**:

1. Create component in `frontend/src/components/`
2. Import and use in your app
3. Changes will reflect immediately

## Production Deployment

### Prerequisites

- Production server with Docker and Docker Compose
- Domain name configured
- SSL certificates (handled automatically by Caddy)

### Deploy Steps

1. **Update .env for production**:
   ```bash
   ENVIRONMENT=PROD
   CADDY_PRIMARY_DOMAIN=yourdomain.com
   CADDY_API_DOMAIN=api.yourdomain.com
   CADDY_ACME_EMAIL=your@email.com
   ```

2. **Run deployment**:
   ```bash
   ./deploy/deploy.sh
   ```

### CI/CD

The project includes GitHub Actions workflows for:

- **Backend tests**: Runs on every push/PR
- **Frontend build**: Validates build process
- **Docker validation**: Checks Docker setup
- **Auto-deployment**: Deploys to production on push to `production` branch

**Required GitHub Secrets**:
- `DEPLOY_HOST`: Production server IP/domain
- `DEPLOY_USER`: SSH username
- `DEPLOY_SSH_KEY`: SSH private key
- `DEPLOY_PATH`: Application path on server

## Documentation

- See `AGENTS.md` for AI agent usage guidelines
- See `CLAUDE.md` for project-specific Claude Code instructions
- See `AUTOMATIC-MIGRATIONS-SETUP.md` for migration details

## Common Commands

```bash
# Start application
docker compose up

# Stop application
docker compose down

# View logs
docker logs app-backend
docker logs app-frontend

# Access database
docker exec -it app-mysql mysql -u user -p

# Rebuild containers
docker compose up --build

# Run backend tests
docker exec app-backend pytest backend/tests/

# Run tests with coverage
docker exec app-backend pytest --cov=app backend/tests/

# Install new frontend package
docker exec app-frontend npm install package-name
```

## Troubleshooting

### Port already in use

```bash
docker compose down
# Or change ports in docker-compose.yml
```

### Database connection issues

```bash
# Check if database is running
docker ps | grep mysql

# View database logs
docker logs app-mysql
```

### Frontend not connecting to backend

Check that `VITE_API_URL` is set correctly in docker-compose.yml.

## License

MIT

## Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Submit a pull request

## Support

For issues and questions, please open a GitHub issue.

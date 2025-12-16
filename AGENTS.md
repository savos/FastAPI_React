# Repository Guidelines

## Project Structure & Module Organization
- `backend/app`: FastAPI entrypoint (`app/main.py`), routers, services, models, schemas, Alembic migrations. Tests live in `backend/tests`.
- `frontend/src`: Vite + React. Components organized by feature. Dev proxy in `vite.config.js`.
- Orchestration: `docker-compose*.yml`, `deploy/` scripts; configs in `docker/`.
- Env: copy `.env.example` → `.env` at repo root.

## Build, Test, and Development Commands
- Docker start/stop: `docker compose up --build` • `docker compose down`.
- Backend tests: `docker exec app-backend pytest -q backend/tests`.
- Logs: `docker logs app-backend` (or `app-frontend`, `app-mysql`).
- Backend local setup: `python -m venv .venv && source .venv/bin/activate && pip install -r backend/requirements.txt`.
- Run API locally: `cd backend && uvicorn app.main:app --reload --host 0.0.0.0 --port 8000`.
- Frontend install/dev/build: `cd frontend && npm install && npm run dev` • `npm run build`.

## Coding Style & Naming Conventions
- Python: PEP 8, 4 spaces, type hints. `snake_case` for functions/vars; `PascalCase` for classes/SQLAlchemy models. All API routes under `/api`.
- JS/React: 2 spaces; `camelCase` for vars/functions; `PascalCase` for components (e.g., `frontend/src/components/Name.jsx`).
- Keep changes minimal and focused; update related docs when touching APIs.

## Testing Guidelines
- Frameworks: `pytest`, `pytest-asyncio`.
- Run all or subsets: `pytest -q backend/tests -k <keyword>` (or via Docker exec above).
- Naming: `test_*.py` under `backend/tests`, mirroring routers/services.
- Prefer small, isolated async tests; cover new endpoints/services and edge cases.

## Commit & Pull Request Guidelines
- Commits: imperative, concise (≤72 chars). Optional scope tags: `[backend]`, `[frontend]`, `[infra]`, `[docs]` (e.g., `[backend] add user endpoint`).
- PRs: clear description, linked issue, test steps; screenshots/GIFs for UI changes. Ensure tests pass and `docker compose up` works cleanly.

## Security & Configuration Tips
- Configure in `.env`: `DB_*`, `JWT_SECRET`, `FRONTEND_URL`. Never commit real secrets.
- DEV: fresh DB creates schema automatically; existing DB runs Alembic migrations on startup. CORS permissive in DEV; restrict via `FRONTEND_URL` in PROD.
- Ensure all sensitive configuration is in environment variables, not hardcoded.

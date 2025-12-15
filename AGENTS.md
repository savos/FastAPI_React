# Repository Guidelines

## Project Structure & Module Organization
- `backend/app`: FastAPI entrypoint (`app/main.py`), routers (auth, domain, ssl, pricing, contact, notification, slack, hotwire, pwa, users, public), services, models, schemas, Alembic migrations, tasks. Tests live in `backend/tests`.
- `frontend/app`: Vite + React (Tailwind, shadcn/ui). Components organized by feature (auth, dashboard, domains, channels, cart, account, ui). Dev proxy in `vite.config.mjs`.
- `PWA/`: Static PWA assets served at `/pwa` via `PWA_STATIC_DIR` or repo `./PWA`.
- Orchestration: `docker-compose*.yml`, `deploy/` scripts; configs in `docker/`.
- Env: copy `.env.example` → `.env` at repo root.

## Build, Test, and Development Commands
- Docker start/stop: `docker compose up --build -d` • `docker compose down`.
- Backend tests: `docker exec drr-backend pytest -q backend/tests`.
- Logs: `docker logs drr-backend` (or `drr-frontend`, `drr-mysql`).
- Backend local setup: `python -m venv .venv && .\\.venv\\Scripts\\activate && pip install -r backend/requirements.txt`.
- Run API locally: `cd backend && uvicorn app.main:app --reload --host 0.0.0.0 --port 8000`.
- Frontend install/dev/build: `cd frontend && npm install && npm run dev` • `npm run build && npm run serve`.

## Coding Style & Naming Conventions
- Python: PEP 8, 4 spaces, type hints. `snake_case` for functions/vars; `PascalCase` for classes/SQLAlchemy models. All API routes under `/api`.
- JS/React: 2 spaces; `camelCase` for vars/functions; `PascalCase` for components (e.g., `frontend/app/components/Name.jsx`).
- Keep changes minimal and focused; update related docs when touching APIs.

## Testing Guidelines
- Frameworks: `pytest`, `pytest-asyncio`.
- Run all or subsets: `pytest -q backend/tests -k <keyword>` (or via Docker exec above).
- Naming: `test_*.py` under `backend/tests`, mirroring routers/services.
- Prefer small, isolated async tests; cover new endpoints/services and edge cases.

## Commit & Pull Request Guidelines
- Commits: imperative, concise (≤72 chars). Optional scope tags: `[backend]`, `[frontend]`, `[infra]`, `[docs]` (e.g., `[backend] add pricing endpoint`).
- PRs: clear description, linked issue, test steps; screenshots/GIFs for UI changes. Ensure tests pass and `docker compose up` works cleanly.

## Security & Configuration Tips
- Configure in `.env`: `DB_*`, `JWT_SECRET`, `FRONTEND_URL`, `SMTP_*`, `SLACK_*`. Never commit real secrets.
- DEV: fresh DB seeds automatically; existing DB runs Alembic migrations on startup. CORS permissive in DEV; restrict via `FRONTEND_URL` in PROD.
- PWA: ensure `./PWA` exists (or set `PWA_STATIC_DIR`); assets served at `/pwa`.


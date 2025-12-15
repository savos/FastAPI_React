# Getting Started with FastAPI + React Stub

This guide will help you set up and run your new FastAPI + React application.

## Initial Setup

### 1. Configure Environment Variables

```bash
cd D:\_python\FastAPI_React

# The .env file already exists, but you should customize it
# Edit .env with your preferred settings
```

**Important variables to configure**:
- `DB_ROOT_PASSWORD`: MySQL root password (change from default)
- `DB_PASSWORD`: Application database password (change from default)
- `JWT_SECRET`: Secret key for JWT tokens (must be at least 32 characters)

### 2. Start the Application

```bash
# Build and start all services
docker compose up --build
```

**What happens**:
1. MySQL database starts and initializes
2. Backend waits for database to be healthy
3. Backend creates database schema using Alembic
4. Frontend starts with hot reload enabled

### 3. Verify Everything Works

**Check the services**:
```bash
docker ps
```

You should see 3 running containers:
- `app-mysql` - Database
- `app-backend` - FastAPI backend
- `app-frontend` - React frontend

**Access the application**:
- Frontend: http://localhost:3000
- Backend API Docs: http://localhost:8000/docs
- Health Check: http://localhost:8000/api/health

The frontend should show "✅ Backend Status: OK" if everything is connected properly.

## Next Steps

### Add Your First Model

1. **Create a model** in `backend/app/models/`:

```python
# backend/app/models/item.py
from sqlalchemy import Column, String, Integer
from app.config.database import Base

class Item(Base):
    __tablename__ = "items"

    id = Column(Integer, primary_key=True, index=True)
    name = Column(String(255), nullable=False)
    description = Column(String(500))
```

2. **Import it** in `backend/app/models/__init__.py`:

```python
from app.models.users import User
from app.models.item import Item

__all__ = ["User", "Item"]
```

3. **Create migration**:

```bash
docker exec app-backend bash -c "cd /backend/app && python -m alembic revision --autogenerate -m 'add item table'"
```

This will create a migration file named like `2501151430_add_item_table.py` (format: YYMMDDHHmm_description)

4. **Restart backend** (migration runs automatically on startup):

```bash
docker compose restart backend
```

### Add Your First API Endpoint

1. **Create a router** in `backend/app/routers/items.py`:

```python
from fastapi import APIRouter, Depends
from sqlalchemy.ext.asyncio import AsyncSession
from app.database.database import get_db
from app.models.item import Item

router = APIRouter(prefix="/items", tags=["items"])

@router.get("/")
async def get_items(db: AsyncSession = Depends(get_db)):
    # Add your logic here
    return {"items": []}

@router.post("/")
async def create_item(name: str, db: AsyncSession = Depends(get_db)):
    # Add your logic here
    return {"message": "Item created"}
```

2. **Register the router** in `backend/app/main.py`:

```python
from app.routers import health, items  # Add items import

# In the app setup:
app.include_router(health.router, prefix="/api")
app.include_router(items.router, prefix="/api")  # Add this line
```

3. **Test the endpoint**: http://localhost:8000/docs

### Add a New Frontend Page

1. **Create component** in `frontend/src/components/Items.jsx`:

```jsx
import { useState, useEffect } from 'react'

export default function Items() {
  const [items, setItems] = useState([])

  useEffect(() => {
    fetch('/api/items')
      .then(res => res.json())
      .then(data => setItems(data.items))
  }, [])

  return (
    <div>
      <h2>Items</h2>
      {items.map(item => (
        <div key={item.id}>{item.name}</div>
      ))}
    </div>
  )
}
```

2. **Use it** in `frontend/src/App.jsx`:

```jsx
import Items from './components/Items'

function App() {
  return (
    <div className="App">
      <Items />
    </div>
  )
}
```

## Development Workflow

### Backend Development

**Files auto-reload on change**, no need to restart.

**Common tasks**:

```bash
# View backend logs
docker logs -f app-backend

# Access Python shell
docker exec -it app-backend python

# Run tests (when you add them)
docker exec app-backend pytest

# Create new migration
docker exec app-backend bash -c "cd /backend/app && python -m alembic revision --autogenerate -m 'description'"

# Run migrations manually
docker exec app-backend bash -c "cd /backend/app && python -m alembic upgrade head"
```

### Frontend Development

**Hot Module Replacement (HMR)** is enabled - changes appear instantly.

**Common tasks**:

```bash
# View frontend logs
docker logs -f app-frontend

# Install new package
docker exec app-frontend npm install package-name

# Access Node shell
docker exec -it app-frontend sh

# Build for production
docker exec app-frontend npm run build
```

### Database Management

```bash
# Access MySQL shell
docker exec -it app-mysql mysql -u user -ppassword app_db

# View tables
docker exec app-mysql mysql -u user -ppassword app_db -e "SHOW TABLES;"

# Backup database
docker exec app-mysql mysqldump -u user -ppassword app_db > backup.sql

# Restore database
docker exec -i app-mysql mysql -u user -ppassword app_db < backup.sql
```

## Project Structure Explained

```
backend/app/
├── config/          # Configuration (env loading, database base)
├── database/        # Database connection and session management
├── migrations/      # Alembic migrations (auto-generated)
├── models/          # SQLAlchemy ORM models (your database tables)
├── routers/         # FastAPI route handlers (your API endpoints)
├── schemas/         # Pydantic models for request/response validation
├── services/        # Business logic (keep routers thin)
└── main.py          # FastAPI app initialization

frontend/src/
├── components/      # Reusable React components
├── App.jsx          # Main application component
├── main.jsx         # React entry point
└── *.css            # Styles
```

## Common Issues

### "Port 3306 already in use"

Another MySQL instance is running:

```bash
# Windows
net stop MySQL80

# Or change port in docker-compose.yml:
ports:
  - "3307:3306"  # Use port 3307 instead
```

### "Database connection failed"

Wait for MySQL to fully start (takes 20-30 seconds on first run):

```bash
docker logs app-mysql
# Look for: "ready for connections"
```

### "Frontend can't connect to backend"

Check backend is running:

```bash
curl http://localhost:8000/api/health
```

Should return: `{"status":"OK","message":"Application is running"}`

### "Migration failed"

Check if models are imported in `backend/app/models/__init__.py`:

```python
# All models MUST be imported here
from app.models.users import User
from app.models.your_model import YourModel

__all__ = ["User", "YourModel"]
```

## Production Deployment

See `deploy/README.md` for production deployment instructions.

Quick production setup:

1. Set `ENVIRONMENT=PROD` in `.env`
2. Configure Caddy domains
3. Run `./deploy/deploy.sh`

## Need Help?

- **API Documentation**: http://localhost:8000/docs
- **FastAPI Docs**: https://fastapi.tiangolo.com/
- **React Docs**: https://react.dev/
- **SQLAlchemy Docs**: https://docs.sqlalchemy.org/
- **Alembic Docs**: https://alembic.sqlalchemy.org/

## Testing

Add tests in `backend/tests/`:

```bash
# Run tests
docker exec app-backend pytest

# Run with coverage
docker exec app-backend pytest --cov=app
```

Frontend tests (when you add them):

```bash
docker exec app-frontend npm test
```

## Clean Up

Stop and remove everything:

```bash
# Stop containers
docker compose down

# Remove volumes (WARNING: deletes all database data)
docker compose down -v

# Remove images
docker rmi fastapi_react-backend fastapi_react-frontend
```

Start fresh:

```bash
docker compose up --build
```

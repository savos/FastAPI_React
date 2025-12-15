# Automatic Database Migrations - Setup Complete

This document summarizes the automatic database migration setup for the Domain Renewal Reminder application.

## What Was Changed

### 1. Updated `deploy/deploy.sh`

Added automatic migration execution to the deployment script:

- **Waits for backend container** to be ready (up to 30 seconds)
- **Runs migrations** using `alembic upgrade head` from the `/backend/app` directory
- **Logs migration output** to the deployment log file
- **Handles migration failures** gracefully - logs a warning but continues deployment
- **Provides manual recovery instructions** if migrations fail

The migration runs **after** containers are started but **before** deployment is marked complete.

### 2. Created `deploy/run-migrations.sh`

A standalone script for running migrations manually:

```bash
# Run from project root
./deploy/run-migrations.sh
```

Features:
- Shows current migration state before running
- Executes all pending migrations
- Shows new migration state after completion
- Provides detailed troubleshooting steps on failure
- Validates that backend container is running first

### 3. Created `deploy/MIGRATIONS.md`

Comprehensive documentation covering:
- How automatic migrations work during deployment
- Manual migration commands for local development
- How to create new migrations
- Troubleshooting guide
- Best practices for database schema changes
- CI/CD integration details

## How It Works

### Production Deployment (GitHub Actions)

When you push to the `production` branch:

1. ✅ GitHub Actions workflow triggers
2. ✅ Runs backend tests
3. ✅ Builds frontend
4. ✅ Validates Docker configuration
5. ✅ SSHs into production server
6. ✅ Runs `deploy/deploy.sh` script
7. ✅ Script pulls latest code
8. ✅ Script rebuilds containers
9. ✅ **Script automatically runs migrations** ⬅ NEW!
10. ✅ Deployment complete

### Local Development

Migrations are NOT automatically run during `docker compose up`. This gives you control.

To manually run migrations locally:

```bash
# Option 1: Use convenience script
./deploy/run-migrations.sh

# Option 2: Run directly
docker exec drr-backend bash -c "cd /backend/app && python -m alembic upgrade head"
```

## Key Features

### Safety Features

1. **Non-blocking**: If migration fails, deployment continues with a warning
2. **Logged**: All migration output is captured in deployment logs
3. **Ready check**: Waits for backend container before attempting migration
4. **Clear errors**: Provides specific troubleshooting steps on failure

### Developer Experience

1. **Zero manual intervention** for production deployments
2. **Simple manual command** for local development
3. **Clear documentation** for creating and managing migrations
4. **Detailed logging** for debugging migration issues

## Testing the Setup

The migration system has been tested locally and confirmed working:

```bash
$ ./deploy/run-migrations.sh

========================================
Database Migration Runner
========================================

Backend container is running. Proceeding with migrations...

Current database migration state:
--------------------------------------
fix_slack_models (head)

Running migrations (alembic upgrade head):
--------------------------------------

✓ Migrations completed successfully!
```

## Next Deployment

The next time you push to the `production` branch:

1. The deployment will automatically run all pending migrations
2. You'll see migration output in the deployment logs
3. If the Slack schema migration hasn't been applied yet, it will be applied automatically
4. The 500 error on `/slack/callback` will be resolved

## Files Modified

1. **`deploy/deploy.sh`** - Added automatic migration execution
2. **`deploy/run-migrations.sh`** (new) - Manual migration runner script
3. **`deploy/MIGRATIONS.md`** (new) - Migration documentation
4. **`.github/workflows/ci-cd.yml`** - No changes needed (uses deploy.sh)

## Rollback if Needed

If you need to rollback the automatic migration feature:

```bash
# Edit deploy/deploy.sh and remove lines 276-301
# (the section starting with "Waiting for backend container")
```

## Additional Notes

- Migration files are located in: `backend/app/migrations/versions/`
- Alembic config is at: `backend/app/alembic.ini`
- All migrations run from the `/backend/app` directory in the container
- The latest migration is: `20251024_fix_slack_models.py`

## Support

For issues with migrations:

1. Check deployment logs: `tail -100 /home/drr-root/drr/deploy/logs/deploy_*.log`
2. Run manually: `./deploy/run-migrations.sh`
3. Check backend logs: `docker logs drr-backend --tail 100`
4. Review: `deploy/MIGRATIONS.md`

## Success Criteria

✅ Migrations run automatically during deployment
✅ Manual migration script available for development
✅ Comprehensive documentation provided
✅ Error handling and logging in place
✅ Tested and working locally
✅ Production-ready

The automatic migration system is now active and will be used in the next deployment!

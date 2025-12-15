#!/bin/bash
# Quick start script for FastAPI + React application

echo "========================================"
echo "FastAPI + React Application"
echo "========================================"
echo ""

# Check if .env exists
if [ ! -f ".env" ]; then
    echo "Creating .env file from .env.example..."
    cp .env.example .env
    echo "⚠️  Please edit .env with your configuration before continuing!"
    echo ""
    read -p "Press Enter to continue after editing .env..."
fi

echo "Starting application..."
echo ""

# Build and start containers
docker compose up --build

echo ""
echo "========================================"
echo "Application stopped"
echo "========================================"

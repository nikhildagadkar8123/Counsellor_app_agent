#!/bin/bash
set -e

echo "========================================"
echo "Starting MHT-CET Agentic RAG Counsellor"
echo "========================================"

# Create runtime directories
mkdir -p storage/chroma_db
mkdir -p storage/uploads
mkdir -p storage/output
mkdir -p sessions

echo "Storage directories created."

# Start FastAPI
echo "Starting FastAPI Backend..."

exec uvicorn api:app \
    --host 0.0.0.0 \
    --port 7860 \
    --log-level info
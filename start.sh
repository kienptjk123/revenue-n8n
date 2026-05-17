#!/bin/sh
set -e

# Map Railway's dynamic PORT to n8n's port variable
export N8N_PORT="${PORT:-5678}"

echo "Starting n8n on port $N8N_PORT..."

# Import workflow on every start (n8n skips duplicates by ID)
n8n import:workflow --input=/home/node/workflows/revenue.json 2>/dev/null || true

echo "Workflow imported. Launching n8n..."

exec n8n start

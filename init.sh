#!/bin/bash

set -e

# ─────────────────────────────────────────
# IdioNode - Local Model Init Script
# ─────────────────────────────────────────

# Load .env
if [ ! -f .env ]; then
  echo "No .env file found. Copying from .env.example..."
  cp .env.example .env
fi

source .env

MODEL=${OLLAMA_MODEL:-llama3.2}

# ─────────────────────────────────────────
# Remove duplicate/unused models
# ─────────────────────────────────────────
cleanup_models() {
  echo "Installed models:"
  docker exec idionode-ollama ollama list

  echo ""
  read -p "Enter model name to remove (or press Enter to skip): " REMOVE_MODEL

  if [ -n "$REMOVE_MODEL" ]; then
    docker exec idionode-ollama ollama rm "$REMOVE_MODEL"
    echo "Removed: $REMOVE_MODEL"
    cleanup_models
  else
    echo "Done cleaning up models"
  fi
}

# ─────────────────────────────────────────
# Run cleanup if --cleanup flag passed
# ─────────────────────────────────────────
if [[ "$1" == "--cleanup" ]]; then
  cleanup_models
  exit 0
fi

# ─────────────────────────────────────────
# Main startup
# ─────────────────────────────────────────
echo ""
echo "Starting IdioNode..."
echo "Model: $MODEL"
echo ""

# Start containers
docker compose up -d

# Wait for Ollama to be healthy
echo "⏳ Waiting for Ollama to be ready..."
until docker exec idionode-ollama /bin/ollama list > /dev/null 2>&1; do
  sleep 2
done

echo "Ollama is running"
echo ""

# Pull model if not already present
echo "Checking for model: $MODEL..."
if ! docker exec idionode-ollama ollama list | grep -q "$MODEL"; then
  echo "⬇Pulling $MODEL (this may take a while on first run)..."
  docker exec idionode-ollama ollama pull "$MODEL"
else
  echo "Model already present, skipping download"
fi

echo ""
echo "IdioNode is ready!"
echo "Ollama API:        http://localhost:11434"
echo "OpenAI-compatible: http://localhost:11434/v1"
echo "Chat UI:           http://localhost:3000"
echo "Model:             $MODEL"
echo ""
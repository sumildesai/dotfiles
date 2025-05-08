#!/bin/bash

# Find and kill the Ollama server process
OLLAMA_PID=$(pgrep -f "ollama serve")

if [ -n "$OLLAMA_PID" ]; then
  echo "Stopping Ollama server (PID: $OLLAMA_PID)..."
  kill "$OLLAMA_PID"
else
  echo "Ollama server is not running."
fi

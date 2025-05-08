#!/bin/bash

# Start Ollama server in background if not running
if ! pgrep -f "ollama serve" > /dev/null; then
  ollama serve > /dev/null 2>&1 &
  sleep 2  # Give it a moment to start
fi

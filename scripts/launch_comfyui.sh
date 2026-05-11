#!/usr/bin/env bash
# Launch ComfyUI server on M-series Mac
# Open http://127.0.0.1:8188 in browser after server binds

set -e

cd "$(dirname "$0")/.."

if [ ! -d "ComfyUI/venv" ]; then
  echo "ERROR: ComfyUI venv missing. Run scripts/install_comfyui.sh first."
  exit 1
fi

cd ComfyUI

echo "Launching ComfyUI on MPS..."
echo "Server will bind in 30-60s on first launch (loading PuLID custom node)."
echo "Browser: http://127.0.0.1:8188"
echo ""
echo "Stop with Ctrl+C."
echo ""

exec venv/bin/python main.py

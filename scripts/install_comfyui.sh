#!/usr/bin/env bash
# Install ComfyUI + PuLID-Flux II for face-consistent image gen
# Mac M-series

set -e

cd "$(dirname "$0")/.."

if [ -d "ComfyUI" ]; then
  echo "ComfyUI already cloned. Skipping clone."
else
  git clone https://github.com/comfyanonymous/ComfyUI.git
fi

cd ComfyUI

# Python venv
if [ ! -d "venv" ]; then
  python3 -m venv venv
fi
source venv/bin/activate

# Mac M-series: standard torch ships with MPS support
pip install --upgrade pip
pip install torch torchvision torchaudio
pip install -r requirements.txt

# PuLID-Flux II custom node
mkdir -p custom_nodes
cd custom_nodes
if [ ! -d "ComfyUI-PuLID-Flux" ]; then
  git clone https://github.com/balazik/ComfyUI-PuLID-Flux.git
fi
cd ComfyUI-PuLID-Flux
# Skip onnxruntime-gpu — that's CUDA-only. Mac uses onnxruntime (CPU/MPS).
grep -v "onnxruntime-gpu" requirements.txt > requirements-mac.txt
pip install -r requirements-mac.txt
rm requirements-mac.txt
cd ../..

echo ""
echo "ComfyUI + PuLID-Flux II installed."
echo ""
echo "NEXT — download model weights (large, ~12GB):"
echo "  1. Flux.1 Dev:    https://huggingface.co/black-forest-labs/FLUX.1-dev"
echo "     -> ComfyUI/models/unet/flux1-dev.safetensors"
echo "  2. PuLID weights: https://huggingface.co/guozinan/PuLID"
echo "     -> ComfyUI/models/pulid/"
echo "  3. Flux VAE:      https://huggingface.co/black-forest-labs/FLUX.1-dev/tree/main"
echo "     -> ComfyUI/models/vae/"
echo ""
echo "Start ComfyUI: cd ComfyUI && source venv/bin/activate && python main.py"
echo "Open: http://127.0.0.1:8188"

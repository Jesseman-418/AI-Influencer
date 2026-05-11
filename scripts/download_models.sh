#!/usr/bin/env bash
# Download required model weights for ComfyUI + PuLID-Flux II
# ~12GB total. Requires HuggingFace account + token for Flux.1-dev (gated).

set -e

cd "$(dirname "$0")/.."

if [ ! -d "ComfyUI" ]; then
  echo "ERROR: ComfyUI not installed. Run install_comfyui.sh first."
  exit 1
fi

if ! command -v huggingface-cli >/dev/null 2>&1; then
  ComfyUI/venv/bin/pip install -U "huggingface_hub[cli]"
fi

HF=ComfyUI/venv/bin/huggingface-cli

echo ""
echo "Step 1 of 4 — HuggingFace login (paste your token)"
echo "  Get token: https://huggingface.co/settings/tokens (read access)"
echo "  Accept Flux.1-dev license: https://huggingface.co/black-forest-labs/FLUX.1-dev"
echo ""
$HF login

mkdir -p ComfyUI/models/{unet,vae,clip,pulid,insightface}

echo ""
echo "Step 2 of 4 — Flux.1-dev (~12 GB, gated)"
$HF download black-forest-labs/FLUX.1-dev flux1-dev.safetensors \
  --local-dir ComfyUI/models/unet

echo ""
echo "Step 3 of 4 — Flux VAE + CLIP"
$HF download black-forest-labs/FLUX.1-dev ae.safetensors \
  --local-dir ComfyUI/models/vae
$HF download comfyanonymous/flux_text_encoders \
  clip_l.safetensors t5xxl_fp16.safetensors \
  --local-dir ComfyUI/models/clip

echo ""
echo "Step 4 of 4 — PuLID-Flux II weights"
$HF download guozinan/PuLID pulid_flux_v0.9.1.safetensors \
  --local-dir ComfyUI/models/pulid

echo ""
echo "All weights downloaded."
echo "Start ComfyUI: cd ComfyUI && source venv/bin/activate && python main.py"
echo "Open: http://127.0.0.1:8188"

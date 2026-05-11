#!/usr/bin/env bash
# Download required model weights for ComfyUI + PuLID-Flux II
# ~22GB total. Requires HuggingFace token + Flux.1-dev license accepted.

set -e

cd "$(dirname "$0")/.."

# Auto-load HF_TOKEN from .env (gitignored) if present
if [ -f ".env" ]; then
  set -a
  source .env
  set +a
fi

if [ ! -d "ComfyUI" ]; then
  echo "ERROR: ComfyUI not installed. Run install_comfyui.sh first."
  exit 1
fi

HF=ComfyUI/venv/bin/hf

if [ -z "$HF_TOKEN" ]; then
  echo ""
  echo "No HF_TOKEN found. Two options:"
  echo "  A) Add to .env file (recommended — auto-loads next time):"
  echo "     echo 'HF_TOKEN=hf_xxx_your_token' > .env && chmod 600 .env"
  echo "  B) Login interactively now:"
  echo "     Get token: https://huggingface.co/settings/tokens (read access)"
  echo "     Accept Flux.1-dev license: https://huggingface.co/black-forest-labs/FLUX.1-dev"
  echo ""
  $HF auth login
fi

mkdir -p ComfyUI/models/{unet,vae,clip,pulid,insightface}

echo ""
echo "Step 2 of 4 — Flux.1-dev FP8 (~12 GB, half-precision, identical face quality)"
$HF download Comfy-Org/flux1-dev flux1-dev-fp8.safetensors \
  --local-dir ComfyUI/models/unet

echo ""
echo "Step 3a of 4 — Flux VAE (~330 MB)"
$HF download black-forest-labs/FLUX.1-dev ae.safetensors \
  --local-dir ComfyUI/models/vae

echo ""
echo "Step 3b of 4 — Flux CLIP encoders FP8 (~5 GB)"
$HF download comfyanonymous/flux_text_encoders \
  clip_l.safetensors t5xxl_fp8_e4m3fn.safetensors \
  --local-dir ComfyUI/models/clip

echo ""
echo "Step 4 of 4 — PuLID-Flux II weights (~1.5 GB)"
$HF download guozinan/PuLID pulid_flux_v0.9.1.safetensors \
  --local-dir ComfyUI/models/pulid

echo ""
echo "All weights downloaded."
echo "Start ComfyUI: bash scripts/launch_comfyui.sh"
echo "Open: http://127.0.0.1:8188"

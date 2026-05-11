#!/usr/bin/env bash
# Install MuseTalk for lip-sync (image/video + audio -> lip-synced video)
# Mac M-series — note: may need CUDA fallback via Colab for some operations

set -e

cd "$(dirname "$0")/.."

if [ -d "MuseTalk" ]; then
  echo "MuseTalk already cloned."
else
  git clone https://github.com/TMElyralab/MuseTalk.git
fi

cd MuseTalk

if [ ! -d "venv" ]; then
  python3 -m venv venv
fi
source venv/bin/activate

pip install --upgrade pip
pip install -r requirements.txt || echo "Some deps may need manual install — see MuseTalk README"

echo ""
echo "MuseTalk cloned + deps attempted."
echo ""
echo "MODEL DOWNLOADS required (see MuseTalk README):"
echo "  - musetalk weights"
echo "  - sd-vae-ft-mse"
echo "  - whisper"
echo "  - dwpose"
echo ""
echo "If MPS path errors on Mac:"
echo "  -> use HuggingFace Space: https://huggingface.co/spaces/TMElyralab/MuseTalk"
echo "  -> OR Google Colab free T4"

#!/usr/bin/env bash
# Install Coqui XTTS-v2 for voice cloning
# Mac M-series

set -e

cd "$(dirname "$0")/.."

if [ ! -d "venv-xtts" ]; then
  python3 -m venv venv-xtts
fi
source venv-xtts/bin/activate

pip install --upgrade pip
pip install TTS

echo ""
echo "Coqui XTTS-v2 installed."
echo ""
echo "USAGE — clone a voice from a 6-10s WAV sample:"
echo ""
echo "  source venv-xtts/bin/activate"
echo "  tts --model_name tts_models/multilingual/multi-dataset/xtts_v2 \\"
echo "      --text 'Your script here' \\"
echo "      --speaker_wav voice/sample.wav \\"
echo "      --language_idx en \\"
echo "      --out_path voice/output.wav"
echo ""
echo "First run downloads ~2GB of model weights."

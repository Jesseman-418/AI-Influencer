#!/usr/bin/env bash
# Install Coqui XTTS-v2 for voice cloning
# Uses uv with Python 3.11 (Coqui TTS doesn't support 3.12)

set -e

cd "$(dirname "$0")/.."

if ! command -v uv >/dev/null 2>&1; then
  echo "uv not found. Install: curl -LsSf https://astral.sh/uv/install.sh | sh"
  exit 1
fi

# Create Python 3.11 venv via uv
if [ ! -d "venv-xtts" ]; then
  uv venv venv-xtts --python 3.11
fi

source venv-xtts/bin/activate

uv pip install --upgrade pip
uv pip install TTS

echo ""
echo "Coqui XTTS-v2 installed (Python 3.11 venv)."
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

# AI-Influencer (Free Stack)

Build 1 consistent AI influencer (face + voice + video) using only free, open-source tools.
M-series Mac. No paid SaaS.

## Quick start

```bash
# 1. Install Draw Things (App Store — free)
open -a "App Store" macappstore://apps.apple.com/app/draw-things/id6444050820

# 2. Install ComfyUI + PuLID-Flux II
bash scripts/install_comfyui.sh

# 3. Install voice cloning
bash scripts/install_xtts.sh

# 4. Install lip-sync
bash scripts/install_musetalk.sh

# 5. Lock hero character
# Open Draw Things → generate face → save to character/hero.png
# Edit character/character-bible.md
```

## Stack

| Layer | Tool | Why |
|---|---|---|
| Image gen | Draw Things + Flux.1 Dev | Mac-native, fastest path |
| Face consistency | ComfyUI + PuLID-Flux II | Same face across all images |
| Image → Video | Wan 2.2 I2V | Best free video model on Mac |
| Voice | Coqui XTTS-v2 | Clone any voice from 6-10s sample |
| Lip-sync | MuseTalk | Sharpest open-source lip-sync 2026 |

## Cost

$0/mo running. ~$0 per asset.

## Strategic frame

This character is a Track B distribution asset for AIOS Growth Operating.
The character is NOT the product. The product is what it sells.

## License

MIT. See LICENSE.

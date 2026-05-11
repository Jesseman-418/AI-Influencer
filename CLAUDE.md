# AI-Influencer — Free Stack

> Standalone project. Builds a consistent AI character that posts photos + videos.
> 100% free. Runs on M-series Mac. No paid SaaS.

## Mission

Build 1 AI influencer (consistent face + voice + video clips) that can post 3-5x/week on Instagram.
Use it as a **distribution asset** — sells PDFs, cohorts, or memberships from the AIOS Track B (Growth Operating).
Per Mike + Vaibhav case studies: AI is the engine, not the product.

## The Stack (locked)

| Layer | Tool | Install path |
|---|---|---|
| Image gen | Draw Things (Mac App Store) — Flux.1 Dev | App Store |
| Face consistency | ComfyUI + PuLID-Flux II | `scripts/install_comfyui.sh` |
| Image → Video | Wan 2.2 I2V (in Draw Things) | Draw Things model picker |
| Voice (TTS) | Coqui XTTS-v2 | `scripts/install_xtts.sh` |
| Lip-sync | MuseTalk | `scripts/install_musetalk.sh` |
| Posting | Manual upload (no auto-poster — IG kills them) | n/a |

## Folder structure

```
AI-Influencer/
├── CLAUDE.md           # this file
├── AGENTS.md           # how Claude should work in this project
├── README.md           # human-facing setup
├── character/          # locked hero face + character bible
├── images/             # generated stills (organized by scene)
├── videos/             # generated clips
├── voice/              # voice samples + cloned outputs
├── scripts/            # install + helper scripts
├── outputs/            # final IG-ready assets
└── reference/          # workflow JSON, model notes, prompts
```

## Build order

1. Install Draw Things (App Store)
2. `scripts/install_comfyui.sh` — ComfyUI + PuLID-Flux II
3. Generate hero face → save to `character/hero.png` + `character/character-bible.md`
4. PuLID-Flux II → 20+ scene shots → `images/`
5. Wan 2.2 I2V → 4-8s clips → `videos/`
6. `scripts/install_xtts.sh` → clone voice to `voice/`
7. `scripts/install_musetalk.sh` → lip-sync clips
8. Compose → upload manually to IG

## Rules

- **Free-only.** If a step needs a paid sub, kill the step.
- **Always push to GitHub.** `gh repo create` once stack is verified.
- **Save every workflow.** Working ComfyUI workflow JSON → `reference/`. Don't lose it.
- **Character bible is the source of truth.** Every prompt seeds from it. No drift.
- **No co-author commits.**

## Strategic frame (from AIOS business-advisor)

This character is a Track B distribution asset. The real product is what it sells (PDF / cohort / membership). Don't fall in love with the AI — fall in love with the funnel.

Kill rule: if no paid conversions tied to character within 90 days of first post → pivot niche, keep stack.

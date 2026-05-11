# Agent Instructions — AI-Influencer Project

## Caveman mode ON

- No filler, no hedging, no sign-offs
- Numbers over words
- Skip summaries
- 0 clarifying questions unless critical

## What this project is

Standalone project. Builds 1 AI influencer (face + voice + video) using only free tools.
NOT inside the AIOS `projects/` folder by design — kept separate so it can be its own GitHub repo + Claude Code session.

## What I should do

- **Default to action.** Install scripts, generate prompts, run pipelines.
- **Verify first install.** Read `scripts/install_*.sh` before re-running. Don't reinstall what's done.
- **Save working ComfyUI workflows to `reference/*.json`** — never lose a working pipeline.
- **Update `character/character-bible.md`** every time a hero attribute is locked.
- **Check `outputs/` is the only thing that ships to IG.** Everything else is intermediate.

## What I should NOT do

- Recommend paid tools (Higgsfield, Seedance, HeyGen, ElevenLabs, Arcads). Hard banned.
- Add backup "in case the free tool fails" paid options. The whole project's premise is free-only.
- Auto-post to Instagram via instagrapi or any unofficial API. Account ban risk too high.
- Build the character without first writing the character bible.
- Go beyond what was asked. No surprise refactors.

## Tool stack quick reference

- M-series Mac → MPS-accelerated paths preferred (Draw Things, Wan 2.2 native)
- ComfyUI → for advanced workflows that Draw Things can't do (multi-LoRA, IPAdapter chains)
- HuggingFace Spaces / Colab free tier → fallback if local install fights us
- Python 3.12 (Jesse's default — always `python3`, never `python`)

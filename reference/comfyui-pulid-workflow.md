# ComfyUI + PuLID-Flux II Workflow

> Once `character/hero.png` is locked, use this workflow to generate every scene shot.

## Prerequisites

1. ComfyUI installed (`bash scripts/install_comfyui.sh` — done)
2. Models downloaded (`bash scripts/download_models.sh` — needs HF login)
3. Hero face exists at `character/hero.png`

## Launch ComfyUI

```bash
cd /Users/jesseman/Downloads/AI-Influencer
bash scripts/launch_comfyui.sh
```

Open http://127.0.0.1:8188 in browser.

## Node graph (the minimum viable PuLID-Flux II workflow)

```
[Load Image: hero.png]
        │
        ▼
[PuLID Flux Insightface Loader] ──► face encoding
        │
        ▼
[Apply PuLID Flux] ◄── [Load Diffusion Model: flux1-dev]
        │              [DualCLIPLoader: clip_l + t5xxl]
        │              [Load VAE: ae.safetensors]
        ▼
[KSampler] ◄── [CLIP Text Encode: scene prompt]
        │      [CLIP Text Encode: negative]
        ▼
[VAE Decode]
        │
        ▼
[Save Image: scene_001.png]
```

## Recommended PuLID parameters

| Param | Value | Why |
|---|---|---|
| `weight` | 0.85 | <0.7 = face drifts, >1.0 = looks pasted-on |
| `start_at` | 0.0 | apply from step 1 |
| `end_at` | 0.85 | release toward end so style/light blend in |
| `fusion` | mean | average across multiple ref images |
| `attn_mask` | none | only needed for multi-person shots |
| `noise` | 0.0 | keep face faithful |

## Scene prompts (12 starter scenes)

Each prompt should KEEP the face description constant + change the scene/clothing/lighting only.

### 1. Home gym — single dumbbell

```
A 27-year-old South Asian woman with shoulder-length black hair in a low ponytail,
oval face with defined jawline, almond dark brown eyes, lean athletic build, wearing
a black ribbed tank top and black bike shorts, holding a single black dumbbell at her
side, standing in a minimalist home gym with concrete floor and white walls, soft
natural side-light from a window, medium-wide shot, photorealistic, 50mm lens
```

### 2. Kitchen — weighing protein

```
Same woman, wearing an oversized off-white t-shirt and black leggings, standing at
a marble kitchen counter, weighing chicken breast on a digital food scale, soft
overhead light, focused expression, marble countertop, minimalist kitchen, candid
documentary style, 35mm lens
```

### 3. Standing desk — laptop

```
Same woman, wearing a charcoal hoodie and black joggers, standing at a height-
adjustable desk typing on a laptop, second monitor visible, ring light setup in
background, plants, indoor afternoon light, three-quarter angle
```

### 4. Outdoor track — morning

```
Same woman, wearing a sand-color sports bra and matching shorts, walking on an
empty running track in early morning light, golden hour, minimal makeup, athletic
posture, wide shot, soft motion blur in background
```

### 5. Mirror selfie — gym

```
Same woman, full-length mirror selfie in a neutral hallway, holding a black phone,
wearing black tank top and bike shorts, athletic build visible, natural lighting,
candid pose
```

### 6. Reading a book — rest day

```
Same woman, wearing oversized off-white t-shirt, sitting on a beige sofa reading a
hardcover book, soft afternoon light from a large window, minimal apartment,
relaxed posture, lifestyle photo
```

### 7. Cooking — eggs

```
Same woman, in a charcoal hoodie, cracking eggs into a non-stick pan on a stovetop,
focused expression, kitchen lit by morning light, candid photo
```

### 8. Stretching — mobility

```
Same woman, in black tank and shorts, performing a hip flexor stretch on a yoga mat,
home gym background, soft side-lighting, three-quarter angle, focused expression
```

### 9. Drinking water — post-workout

```
Same woman, in black tank top, drinking from a stainless steel water bottle, sweat
on collarbone visible, neutral wall background, natural light from left, head
tilted slightly back
```

### 10. Whiteboard — teaching

```
Same woman, in oversized off-white t-shirt, writing macros math on a whiteboard
mounted on wall, three-quarter back angle showing profile, indoor studio light,
educational vibe
```

### 11. Walking outdoors — casual

```
Same woman, in charcoal hoodie and joggers, walking down a tree-lined street, hands
in hoodie pocket, soft late-afternoon light, candid lifestyle photo, three-quarter
angle
```

### 12. Sunlit window — portrait

```
Same woman, in off-white t-shirt, standing by a large window with soft daylight
streaming in from the left, eyes looking out window in profile, contemplative
expression, vertical portrait composition
```

## Negative prompt (use for ALL scenes)

```
cartoon, anime, 3d render, CGI, plastic skin, beauty filter, instagram filter,
heavy makeup, oversaturated, neon colors, logos, text, watermark, deformed hands,
extra fingers, asymmetric face, baby face, child, multiple people, crowd
```

## Save outputs to

`/Users/jesseman/Downloads/AI-Influencer/images/scene_001.png` ... `scene_012.png`

## After generating 12 scenes

Pick the best 6-8 → these become source for Wan 2.2 I2V → 4-8 second clips → IG.

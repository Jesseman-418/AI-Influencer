# Draw Things — Hero Face Generation Prompts

> Use these in Draw Things (Mac App Store) with **Flux.1 Dev** or **Flux.1 Schnell** model.
> Goal: generate ONE hero face → save as `character/hero.png` → feed to PuLID-Flux II for all subsequent shots.

## Critical setup in Draw Things

| Setting | Value |
|---|---|
| Model | Flux.1 Dev (better) or Flux.1 Schnell (4-step, faster) |
| Resolution | 1024x1024 or 832x1216 (portrait) |
| Steps | 28 (Dev) / 4 (Schnell) |
| CFG / Guidance | 3.5 |
| Sampler | Euler |
| Seed | Lock once you find a good face — write it down here |

## Hero face prompt (the master)

```
A close-up portrait of a 27-year-old South Asian woman, professional studio lighting,
oval face shape with defined jawline and high cheekbones, almond-shaped dark brown eyes
slightly hooded, straight nose, natural eyebrows, light makeup with neutral lips,
medium-warm skin tone (Fitzpatrick type IV), confident relaxed expression with subtle
closed-mouth smile, looking directly at camera, lean athletic build, shoulder-length
straight black hair styled in a low ponytail, wearing a simple black ribbed tank top,
plain off-white background, soft natural light from upper-left, sharp focus on eyes,
high detail skin texture, photorealistic, 85mm lens, shallow depth of field, professional
headshot quality
```

**Negative prompt** (Flux ignores most negatives but adding helps):

```
cartoon, anime, illustration, painting, drawing, sketch, 3d render, CGI, plastic skin,
oversaturated, low resolution, blurry, distorted face, asymmetric eyes, extra fingers,
heavy makeup, glamour, beauty filter, instagram filter, baby face, child, old, wrinkles,
bright colors, neon, logos
```

## Variation prompts (generate 6-12, pick 1)

Same as master, but change one variable each time:

1. `...with a slight three-quarter angle to the right...`
2. `...looking slightly off-camera to the left, contemplative expression...`
3. `...with hair in a half-up half-down style instead of a low ponytail...`
4. `...wearing a simple off-white t-shirt instead of a tank top...`
5. `...with warmer golden-hour lighting from the right...`
6. `...slightly fuller smile showing some teeth...`

## Selection criteria (pick THE hero)

The hero face becomes the seed for every PuLID run. Pick the one that:

- Has the **most defined jawline and cheekbones** (PuLID exaggerates softer features)
- Has **clearly visible both pupils** (no squinting, no closed eye)
- Faces **front or 1/8 turn** (not full profile — too few landmarks for PuLID)
- Has **even, balanced facial lighting** (no half-shadow that PuLID will replicate forever)
- Looks like a **real person**, not a "beautiful AI woman" archetype (beauty-filter aesthetic = clone-able instantly)

## After picking the hero

1. Save the file as `character/hero.png` (PNG, not JPEG — preserves alpha if any)
2. Save the **seed number** to this file under "Locked seed" below
3. Take **3 backup angles** of the same face (3/4 left, 3/4 right, slight up-tilt) → save as `character/hero-3q-left.png` etc. PuLID can use multiple ref images.
4. Update `character/character-bible.md` "Hero photo" row.

## Locked seed

- Hero seed: **TBD**
- Generated on: **TBD**
- Draw Things model version: **TBD**

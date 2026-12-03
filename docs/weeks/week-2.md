# Week 2 — Car Render System & Selection Flow

## Goal
Build the car selection UI and establish the AI render pipeline for generating car images with color variants.

## Tasks

### Day 1-2: AI Car Render Pipeline
- [ ] Research and select AI model for car renders:
  - Option A: Stable Diffusion XL with ControlNet (best quality)
  - Option B: Flux (faster, good quality)
  - Use img2img or text2img with consistent style prompt
- [ ] Create a standard prompt template for consistent renders:
  - Side-profile view, studio lighting, transparent/dark background
  - Clean, illustration-style (not photorealistic)
  - Standardized framing and positioning
- [ ] Generate base renders (white/neutral) for first 5 car models:
  - Nissan X-Trail T30 Facelift (2007)
  - Toyota Aqua (NHP10)
  - Suzuki WagonR (MH55S)
  - Honda Fit (GK)
  - Toyota Prius (XW30)
- [ ] Create headlight overlay images for each model
- [ ] Process images: remove background, standardize dimensions, optimize PNGs

### Day 3-4: Color Tinting System
- [ ] Implement `CarRenderWidget` in Flutter:
  - Load base car image (white/neutral)
  - Apply color tint using `ColorFiltered` with `BlendMode.color` or `BlendMode.hue`
  - Composite headlight overlay on top
  - Test with multiple colors to ensure quality
- [ ] Fine-tune tinting approach:
  - May need HSL manipulation rather than simple color blend
  - Test metallic/pearl colors
  - Ensure dark colors (black, dark blue) look realistic
- [ ] Seed `color_variants` table with 6-8 factory colors per model (with hex codes)

### Day 5-6: Car Selection UI
- [ ] Build brand selection screen (grid of brand logos)
- [ ] Build model selection screen (list of models per brand, with year/generation)
- [ ] Build color picker screen (horizontal scroll of color circles, live preview)
- [ ] Save selected car + color to `shared_preferences`
- [ ] Load saved car on app start and display on dashboard

### Day 7: Generate Remaining Car Renders
- [ ] Generate base renders for remaining 10 car models
- [ ] Create headlight overlays for all models
- [ ] Process and add to assets
- [ ] Seed all car model data into Supabase
- [ ] Upload images to Supabase Storage (backup/future OTA delivery)

## Deliverable
Users can browse brands → select model → pick color → see their car rendered on the dashboard with accurate color tinting.

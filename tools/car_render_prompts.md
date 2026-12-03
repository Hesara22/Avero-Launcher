# Avero Car Render Generation — ChatGPT/DALL-E Prompts

## Instructions
1. Open ChatGPT (GPT-4 with DALL-E)
2. Copy each prompt below and paste into ChatGPT
3. Download the generated image
4. Save with the exact filename shown (into `assets/cars/base/`)
5. After all renders are generated, run the processing script to remove backgrounds and standardize

## Important Notes
- Generate ONE car at a time for best quality
- If the result looks wrong, regenerate with "make it more accurate" or add specific details
- All renders must be WHITE/LIGHT SILVER color — we apply colors programmatically in the app
- Ask for PNG with transparent background when possible

---

## Master Style Prompt (paste this FIRST as context)

```
I'm building a car launcher app and need consistent car renders. For every car I request, please generate:

- A side profile view (driver side, facing left)
- Studio lighting on a pure black background (#000000)
- The car must be WHITE or LIGHT SILVER color
- Clean, slightly stylized digital illustration style (not photorealistic, not cartoon)
- The car should be centered, taking up about 80% of the image width
- Consistent perspective: eye-level, slight 3/4 angle (about 10-15 degrees, mostly side view)
- No reflections on the ground, no shadows, no text, no watermarks
- High detail on headlights, grille, wheels, and body lines
- Image size: 1792x1024 (wide format)

Please confirm you understand, then I'll give you the specific car models.
```

---

## Individual Car Prompts

### 1. Toyota Aqua NHP10 (2011-2017)
**Filename:** `toyota_aqua_nhp10.png`
```
Generate a Toyota Aqua (Prius C) NHP10 first generation (2011-2017 model). White color, side profile facing left, on pure black background. It's a small 5-door hatchback with distinctive split rear window design and hybrid badge. Keep the same studio style as discussed.
```

### 2. Toyota Prius XW30 (2009-2015)
**Filename:** `toyota_prius_xw30.png`
```
Generate a Toyota Prius third generation XW30 (2009-2015 model). White color, side profile facing left, on pure black background. Distinctive aerodynamic teardrop shape, triangular LED taillights, and signature Prius front fascia. Same studio style.
```

### 3. Toyota Vitz/Yaris XP130 (2010-2019)
**Filename:** `toyota_vitz_xp130.png`
```
Generate a Toyota Vitz (also known as Yaris) XP130 third generation (2010-2019). White color, side profile facing left, on pure black background. Compact 5-door hatchback with rounded front design and Toyota's signature grille. Same studio style.
```

### 4. Toyota Corolla Axio NKE165 (2012-2021)
**Filename:** `toyota_corolla_axio_nke165.png`
```
Generate a Toyota Corolla Axio E160 series (2012-2021 model, Japanese domestic market sedan). White color, side profile facing left, on pure black background. Compact 4-door sedan, conservative and clean design with Toyota badge. Same studio style.
```

### 5. Suzuki WagonR MH55S (2017-2024)
**Filename:** `suzuki_wagonr_mh55s.png`
```
Generate a Suzuki WagonR sixth generation MH55S (2017-2024, Japanese kei car). White color, side profile facing left, on pure black background. Tall, boxy kei car with flat roof, tall windows, sliding rear door, and distinctive front face with round-ish headlights. Same studio style.
```

### 6. Suzuki Alto HA36S (2014-2021)
**Filename:** `suzuki_alto_ha36s.png`
```
Generate a Suzuki Alto eighth generation HA36S (2014-2021, Japanese kei car). White color, side profile facing left, on pure black background. Very small, lightweight kei car with simple, angular design, small wheels, and minimalist front face. Same studio style.
```

### 7. Suzuki Swift ZC33S (2017-2023)
**Filename:** `suzuki_swift_zc33s.png`
```
Generate a Suzuki Swift fourth generation ZC33S (2017-2023). White color, side profile facing left, on pure black background. Sporty compact hatchback with floating roof design (blacked-out C-pillar), aggressive front grille, and muscular wheel arches. Same studio style.
```

### 8. Honda Fit/Jazz GK (2013-2020)
**Filename:** `honda_fit_gk.png`
```
Generate a Honda Fit (Jazz) third generation GK series (2013-2020). White color, side profile facing left, on pure black background. Compact 5-door hatchback with Honda's solid wing face design, prominent character line running along the side, and large greenhouse. Same studio style.
```

### 9. Honda Vezel/HR-V RU (2013-2021)
**Filename:** `honda_vezel_ru.png`
```
Generate a Honda Vezel (HR-V) first generation RU series (2013-2021). White color, side profile facing left, on pure black background. Compact SUV/crossover with coupe-like roofline, hidden rear door handles, prominent wheel arches, and Honda's signature front face. Same studio style.
```

### 10. Honda Grace GM (2014-2020)
**Filename:** `honda_grace_gm.png`
```
Generate a Honda Grace GM series (2014-2020, Japanese domestic market). White color, side profile facing left, on pure black background. Compact 4-door sedan based on the Honda City/Fit platform, clean elegant design with chrome accent line, Honda badge. Same studio style.
```

### 11. Nissan X-Trail T30 Facelift (2003-2007) ⭐ PRIORITY
**Filename:** `nissan_xtrail_t30_facelift.png`
```
Generate a Nissan X-Trail T30 FACELIFT model (2003-2007, post-facelift version). White color, side profile facing left, on pure black background. This is the first generation X-Trail with the 2003+ facelift — boxy, rugged compact SUV with roof rails, squared-off wheel arches, revised front bumper and headlights compared to pre-facelift. It has a distinctive upright, utilitarian design. Same studio style.
```

### 12. Nissan March/Micra K13 (2010-2017)
**Filename:** `nissan_march_k13.png`
```
Generate a Nissan March (Micra) K13 fourth generation (2010-2017). White color, side profile facing left, on pure black background. Small 5-door hatchback with bubbly, rounded design, large headlights flowing into the hood, and a friendly front face. Same studio style.
```

### 13. Perodua Axia (2014-2023)
**Filename:** `perodua_axia.png`
```
Generate a Perodua Axia first generation (2014-2023, Malaysian market car). White color, side profile facing left, on pure black background. Very small budget 5-door hatchback, similar in size to Daihatsu Mira, simple clean design with small wheels and basic proportions. Same studio style.
```

### 14. Mitsubishi Lancer CS (2000-2007)
**Filename:** `mitsubishi_lancer_cs.png`
```
Generate a Mitsubishi Lancer CS series (Cedia, 2000-2007). White color, side profile facing left, on pure black background. Compact 4-door sedan with Mitsubishi's signature front grille, clean side profile with subtle character line, and conservative but sporty proportions. Same studio style.
```

### 15. Micro Panda (2012-2018)
**Filename:** `micro_panda.png`
```
Generate a Micro Panda (Geely LC/Panda, sold as Micro Panda in Sri Lanka, 2012-2018). White color, side profile facing left, on pure black background. Very small city car with cute, rounded design inspired by panda bear face — round headlights, smiling grille, compact proportions, small wheels. Same studio style.
```

---

## Headlight Overlays

After generating all base renders, ask ChatGPT for headlight-on versions:

```
Now take the [CAR MODEL] render you just created and add realistic glowing headlights — the headlights should be turned on with a warm white/yellow glow and light beam effect. Keep everything else the same. Same pure black background.
```

Save these as: `assets/cars/lights/[same_filename]`

---

## Post-Processing Checklist
After downloading all images:
- [ ] Verify each car looks accurate to the real model
- [ ] All images are on black/transparent background
- [ ] All cars face the same direction (left)
- [ ] Consistent size and positioning
- [ ] Run the processing script to standardize dimensions

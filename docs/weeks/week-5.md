# Week 5 — Settings, Polish & Headlight Animation

## Goal
Add settings screen, headlight animation, and polish the overall UX for release readiness.

## Tasks

### Day 1-2: Settings Screen
- [ ] Build settings screen accessible from dashboard gear icon:
  - Change car model (opens car selection flow)
  - Change car color
  - Day/night mode toggle (auto / always dark / always light)
  - Speed unit (km/h — default and only for now)
  - About / version info
- [ ] Smooth transition animation to/from settings
- [ ] All settings persisted in `shared_preferences`

### Day 3: Headlight Animation
- [ ] Implement headlight overlay system:
  - Detect device time or manual toggle
  - Animate headlight overlay fade-in/out
  - Composite headlight image on top of base car render
- [ ] Add subtle glow effect around headlight area
- [ ] Trigger: auto at night time, or when day/night mode switches

### Day 4-5: UI/UX Polish
- [ ] Add app startup splash screen (Avero logo/name)
- [ ] First-run onboarding flow:
  1. Welcome screen
  2. Select your car (brand → model → color)
  3. Grant permissions (location, notification listener)
  4. Set as default launcher prompt
  5. Done → dashboard
- [ ] Smooth page transitions throughout
- [ ] Loading states for car images
- [ ] Error states (no GPS, no music, etc.)
- [ ] Haptic feedback on button presses

### Day 6-7: Performance & Testing
- [ ] Profile app performance:
  - Memory usage with car renders loaded
  - GPU rendering (should maintain 60fps)
  - Battery impact of GPS polling
- [ ] Optimize car render images (compress PNGs, consider WebP)
- [ ] Test on low-end devices (2GB RAM, Android 5)
- [ ] Fix any jank or performance issues
- [ ] Test full user flow end-to-end

## Deliverable
Polished app with settings, onboarding, headlight animation, and smooth performance ready for initial testing.

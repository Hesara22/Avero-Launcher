# Week 1 — Project Setup & Launcher Shell

## Goal
Get a Flutter app running that can register as an Android home screen launcher and display a basic screen on a car head unit.

## Tasks

### Day 1-2: Project Scaffolding
- [ ] Initialize Flutter project (`flutter create avero`)
- [ ] Set up folder structure as per CLAUDE.md architecture
- [ ] Add core dependencies to `pubspec.yaml`:
  - `riverpod` / `flutter_riverpod` (state management)
  - `geolocator` (GPS speed)
  - `supabase_flutter` (backend)
  - `shared_preferences` (local storage)
  - `google_fonts` (typography)
- [ ] Set up Android manifest for head unit targeting:
  - Min SDK 21 (Android 5)
  - Landscape orientation locked
  - Full-screen / immersive mode
- [ ] Configure app theme (dark theme default, head-unit-friendly sizing)

### Day 3-4: Android Launcher Registration
- [ ] Add `CATEGORY_HOME` and `CATEGORY_DEFAULT` intent filters to `AndroidManifest.xml`
- [ ] Create Kotlin platform channel bridge for launcher events
- [ ] Handle "set as default launcher" flow
- [ ] Test on emulator — app should appear in launcher selection dialog
- [ ] Handle back button behavior (should stay on launcher, not exit)

### Day 5: Basic Dashboard Layout
- [ ] Create main dashboard screen with placeholder zones:
  - Car display area (center) — placeholder image for now
  - Speed display (large, readable) — static "0 km/h" for now
  - Music bar (bottom) — placeholder
  - Time & date display
- [ ] Optimize touch targets for 9-10" screens (min 48dp, prefer 56dp+)
- [ ] Test landscape layout at common head unit resolutions (1024x600, 1280x720)

### Day 6-7: Supabase Setup
- [ ] Create Supabase project
- [ ] Create `brands`, `car_models`, `color_variants` tables (schema from CLAUDE.md)
- [ ] Seed initial brand data (Toyota, Suzuki, Honda, Nissan, Mitsubishi, Perodua, Micro)
- [ ] Set up Supabase Flutter client with anon key
- [ ] Test basic query from app → Supabase

## Deliverable
A Flutter app that registers as an Android launcher, shows a dark dashboard layout with placeholder content, and connects to Supabase.

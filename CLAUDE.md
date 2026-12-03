# Avero — Android Car Launcher

## Project Overview
Avero is a Flutter-based Android launcher app for aftermarket car head units (9-10 inch screens) targeting the Sri Lankan market. It displays the user's actual car model with color customization, real-time speed, and music integration.

Inspired by [Drive Launcher](https://www.drivelauncher.lk/) but using AI-generated car renders instead of hand-illustrated artwork.

## Tech Stack
- **Frontend**: Flutter / Dart
- **Backend**: Supabase (auth, database, storage)
- **Car Renders**: AI-generated images (Stable Diffusion / Flux), color variants via programmatic tinting
- **Target**: Android 5+, 2GB+ RAM, 9-10 inch car head unit screens
- **Distribution**: Direct APK download

## Architecture

```
avero/
├── lib/
│   ├── main.dart
│   ├── app.dart
│   ├── core/
│   │   ├── constants/        # App-wide constants, colors, dimensions
│   │   ├── theme/            # Day/night themes, head unit optimized
│   │   ├── services/         # GPS, media session, supabase client
│   │   └── utils/            # Helpers
│   ├── features/
│   │   ├── launcher/         # Home screen launcher functionality
│   │   │   ├── screens/      # Main dashboard screen
│   │   │   ├── widgets/      # Speedometer, music bar, car display
│   │   │   └── providers/    # State management
│   │   ├── car_selection/    # Car brand/model/color picker
│   │   │   ├── screens/
│   │   │   ├── widgets/
│   │   │   └── models/       # Car, Brand, ColorVariant data models
│   │   ├── settings/         # App settings, layout picker
│   │   └── speed/            # GPS speed provider
│   ├── data/
│   │   ├── models/           # Data classes
│   │   ├── repositories/     # Supabase data access
│   │   └── local/            # Local storage (selected car, prefs)
│   └── widgets/              # Shared widgets
├── assets/
│   ├── cars/                 # AI-generated car render PNGs
│   │   ├── base/             # White/neutral base renders per model
│   │   └── lights/           # Headlight overlay images
│   ├── fonts/
│   └── icons/
├── android/                  # Android launcher config (home screen replacement)
├── supabase/                 # Supabase migrations, seed data
└── tools/                    # Scripts for car render generation/processing
```

## Key Technical Decisions

### Launcher Functionality
Flutter doesn't natively support Android launcher mode. We need:
- Android native code (Kotlin) to register as a home screen launcher via `AndroidManifest.xml`
- `CATEGORY_HOME` and `CATEGORY_DEFAULT` intent filters
- Platform channel to communicate launcher events to Flutter

### Car Render System
- Generate base car renders in white/neutral using AI (Stable Diffusion)
- Apply color tinting programmatically in Flutter using `ColorFiltered` or `BlendMode`
- Separate headlight overlay PNGs composited on top
- Store car metadata (brand, model, year, available colors with hex codes) in Supabase
- Bundle initial car images in APK assets, fetch new ones from Supabase storage

### Speed Display
- GPS-based using `geolocator` package
- Update interval: ~1 second
- Display in km/h (Sri Lankan standard)
- Handle GPS unavailable state gracefully

### Music Integration
- Use Android `MediaSession` API via platform channel
- Read currently playing: track name, artist, album art, playback state
- Send play/pause/next/previous commands
- Works with any music app (Spotify, YouTube Music, local players)

### State Management
- Riverpod for state management (lightweight, testable)

### Day/Night Mode
- Auto-detect via ambient light sensor or time-based
- Dark theme default (better for driving)

## Supabase Schema (Initial)

```sql
-- Car brands
CREATE TABLE brands (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  name TEXT NOT NULL,
  logo_url TEXT,
  sort_order INT DEFAULT 0
);

-- Car models
CREATE TABLE car_models (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  brand_id UUID REFERENCES brands(id),
  name TEXT NOT NULL,
  generation TEXT,
  year_start INT,
  year_end INT,
  variant TEXT,  -- e.g., 'facelift', 'pre-facelift'
  image_width INT,
  image_height INT,
  base_image_url TEXT,
  lights_image_url TEXT
);

-- Color variants per car model
CREATE TABLE color_variants (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  car_model_id UUID REFERENCES car_models(id),
  name TEXT NOT NULL,         -- e.g., 'Steel Silver Metallic'
  hex_code TEXT NOT NULL,     -- e.g., '#55585d'
  is_default BOOLEAN DEFAULT false
);
```

## Initial Car Models (MVP)

| Brand    | Model                        | Years     |
|----------|------------------------------|-----------|
| Toyota   | Aqua (NHP10)                 | 2011-2017 |
| Toyota   | Prius (XW30)                 | 2009-2015 |
| Toyota   | Vitz/Yaris (XP130)           | 2010-2019 |
| Toyota   | Corolla Axio (NKE165)        | 2012-2021 |
| Suzuki   | WagonR (MH55S)               | 2017-2024 |
| Suzuki   | Alto (HA36S)                 | 2014-2021 |
| Suzuki   | Swift (ZC33S)                | 2017-2023 |
| Honda    | Fit/Jazz (GK)                | 2013-2020 |
| Honda    | Vezel/HR-V (RU)              | 2013-2021 |
| Honda    | Grace (GM)                   | 2014-2020 |
| Nissan   | X-Trail T30 Facelift         | 2003-2007 |
| Nissan   | March/Micra (K13)            | 2010-2017 |
| Perodua  | Axia                         | 2014-2023 |
| Mitsubishi| Lancer (CS)                 | 2000-2007 |
| Micro    | Panda                        | 2012-2018 |

## Commands

```bash
# Run app
flutter run

# Build APK
flutter build apk --release

# Run on specific device
flutter run -d <device_id>

# Generate launcher icons
flutter pub run flutter_launcher_icons

# Supabase local dev
supabase start
supabase db reset
```

## Weekly Work Plans
See `docs/weeks/` directory for detailed weekly breakdowns.

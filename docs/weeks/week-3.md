# Week 3 — Speed Display & Core Dashboard

## Goal
Implement GPS-based speedometer and build the main dashboard layout with real data.

## Tasks

### Day 1-2: GPS Speed Service
- [ ] Implement `SpeedService` using `geolocator` package:
  - Request location permissions (fine location for GPS)
  - Stream position updates at ~1 second intervals
  - Calculate speed from GPS data (m/s → km/h)
  - Smooth speed readings (rolling average of last 3 readings to reduce jitter)
- [ ] Create `SpeedProvider` (Riverpod) exposing:
  - Current speed (km/h, integer)
  - GPS status (active, no signal, permission denied)
  - Max speed for current session (optional)
- [ ] Handle edge cases:
  - GPS not available / no fix yet → show "--" or "0"
  - Stationary detection (speed < 2 km/h → show 0)
  - App in background → pause GPS to save battery

### Day 3-4: Speedometer Widget
- [ ] Build large speedometer display widget:
  - Big, bold speed number (easily readable while driving)
  - "km/h" label underneath
  - Minimum font size: 72sp for speed number
  - High contrast: white on dark background
- [ ] Optional: analog-style circular gauge behind the number
- [ ] Animate speed changes smoothly (number counter animation)
- [ ] Test readability at arm's length (simulating in-car distance)

### Day 5-6: Dashboard Layout Assembly
- [ ] Combine all elements into main dashboard:
  - Car render (center, with selected car + color)
  - Speed display (prominent position — left or top)
  - Time & date (top corner)
  - Music bar placeholder (bottom)
  - Settings gear icon
- [ ] Implement layout using `Stack` / `Positioned` for flexible placement
- [ ] Ensure everything works in landscape at:
  - 1024x600 (common budget head units)
  - 1280x720 (mid-range head units)
  - 1920x1080 (high-end head units)
- [ ] Add subtle animations:
  - Car render entrance animation on app start
  - Smooth transitions when switching views

### Day 7: Day/Night Mode
- [ ] Implement theme switching:
  - Dark mode (default, for night driving)
  - Light mode (optional, for daytime)
  - Auto-switch based on time of day (6am/6pm) as initial approach
- [ ] Create `ThemeProvider` with Riverpod
- [ ] Store preference in `shared_preferences`
- [ ] Ensure all widgets respect current theme

## Deliverable
A functional dashboard showing the selected car, live GPS speed, time/date, with day/night theming — all optimized for head unit screens.

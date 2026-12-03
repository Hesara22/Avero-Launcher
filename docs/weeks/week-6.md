# Week 6 — APK Build, Testing & Soft Launch

## Goal
Build release APK, test thoroughly, and prepare for initial distribution.

## Tasks

### Day 1-2: Release Build
- [ ] Configure release signing:
  - Generate release keystore
  - Configure `build.gradle` for release signing
  - Store keystore securely (NOT in git)
- [ ] Build release APK: `flutter build apk --release`
- [ ] Optimize APK size:
  - Enable R8/ProGuard shrinking
  - Strip unused resources
  - Consider per-ABI split APKs (arm64-v8a primary)
- [ ] Test release APK on actual device (not debug mode)

### Day 3-4: Real Device Testing
- [ ] Test on actual car head unit (if available):
  - Boot behavior (auto-start as launcher)
  - Touch responsiveness
  - Screen brightness / readability
  - GPS accuracy while driving
  - Music controls while driving
  - Overall stability over extended use
- [ ] Test on Android tablet (landscape, as fallback test device)
- [ ] Fix any real-device-specific issues

### Day 5-6: Bug Fixes & Final Polish
- [ ] Fix all bugs found during testing
- [ ] Ensure crash-free experience:
  - Add global error handler
  - Handle all permission denial gracefully
  - Handle Supabase connection failures (app works offline)
- [ ] Final UI review — spacing, alignment, readability
- [ ] Verify all 15 car models render correctly with all color variants

### Day 7: Soft Launch Prep
- [ ] Create simple landing page (can be a single HTML page for now)
- [ ] Prepare APK for distribution:
  - Version 1.0.0
  - Clear app name "Avero" and icon
- [ ] Write basic installation guide for users:
  - How to install APK on car head unit
  - How to set as default launcher
  - How to grant permissions
- [ ] Share with 2-3 friends/family for initial feedback
- [ ] Collect feedback and create backlog for v1.1

## Deliverable
Release-ready APK (v1.0.0) tested on real hardware, with installation guide, ready for soft launch distribution.

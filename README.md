# Guntakal Media — Flutter starter

Black & Gold bilingual (Telugu/English) community app starter.

## Included
- Home/community feed UI
- Telugu / English toggle
- Local post composer (in-memory demo)
- Creative Studio entry points: Photo Editor, HD Enhancer, Poster Designer, AI Image Generator
- Explore and Profile placeholders
- Single-owner Super Admin placeholder screen

## Build
Requires Flutter SDK (stable) and Android SDK:
```bash
flutter pub get
flutter build apk --release
```
APK output: `build/app/outputs/flutter-apk/app-release.apk`

## Important
This is a front-end starter, not a production app. Posts are in memory only. Authentication,
Firebase/Firestore/Storage, real image editing, AI generation, moderation, and secure backend
must be implemented and configured before public release. Super Admin access must be enforced
server-side using a verified Firebase UID; hiding a screen in the UI is not security.

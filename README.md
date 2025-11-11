# Test Task Flutter Application

This repository contains the Flutter interview assignment delivered as a feature-complete mobile experience. The README consolidates every asset required for review so stakeholders can explore the build, inspect the UX, and understand the implementation quickly.

---

## 1. Dependencies Used & Why

- `cupertino_icons` — ships the iOS icon pack used alongside the default Material set so the UI stays platform-consistent.
- `get` — lightweight state management, navigation, and dependency injection; keeps controllers lean and reactive without boilerplate.
- `flutter_svg` — renders vector-based illustrations and icons (`assets/icons/`) crisply on any screen density.
- `intl` — formats dates and numbers for locale-aware UI components across the app.

---

## 2. Project Structure

```
lib/
├── core/
│   ├── app_assets.dart          # Central reference for asset paths
│   ├── extension/               # Global Dart extensions (e.g., padding helpers)
│   └── theme/                   # Design system: colors, constants, text styles
├── modules/                     # Feature-first folders for each screen
│   ├── home_screen/
│   │   ├── controller/          # GetX controllers + state
│   │   ├── model/               # Data models specific to Home
│   │   ├── view/                # UI widgets composing the screen
│   │   └── widgets/             # Reusable, feature-scoped widgets
│   ├── mood_screem/             # Mood tracking experience (controller, view, widgets)
│   └── plan_screen/             # Workout planning flow (controller, model, view, widget)
└── widget/                      # Shared widgets available across modules
    ├── app_export.dart          # Barrel file aggregating shared exports
    ├── app_image.dart           # Helpers for rendering asset images/SVGs
    ├── bottom_navbar.dart       # Global bottom navigation component
    └── coustom_text.dart        # Text widget with app-wide typography defaults
```

Additional platform folders (`android/`, `ios/`, `web/`, `windows/`, `linux/`, `macos/`) are the standard Flutter-generated scaffolding needed to build the app on each target.

---

## 3. App Screenshots

Inline previews (click to open the full-resolution image):

- ![Home Screen](https://drive.google.com/uc?export=view&id=1UlLDlX7FNmY2x1VBBi3QCkYGkD-8jfLu)
- ![Plan Screen](https://drive.google.com/uc?export=view&id=1tror-zn4RP8HKTeDtJIRT1ZwXJX6hZXH)
- ![Mood Screen](https://drive.google.com/uc?export=view&id=1hb988FMTIGJkkVY-pLgM_piVh8wmpMNT)

For convenience, you can also browse the shared Google Drive folder that hosts the entire screenshot set:

- [View Screenshot Gallery](https://drive.google.com/drive/folders/1x1O98Jm1eeOCWYJp4lyVSimlUbU4i_YU?usp=sharing)

---

## 4. App Video

- [▶️ Watch App Demo Video](https://drive.google.com/file/d/1JrtFgfmxsfxzne2fci9DtyGAcJdxlAVP/preview) — opens the preview player in-browser.
- [⬇️ Direct MP4 Download](https://drive.google.com/uc?export=download&id=1JrtFgfmxsfxzne2fci9DtyGAcJdxlAVP)

---

## 5. App APK

- [⬇️ Download Release APK](https://drive.google.com/uc?export=download&id=1A8tuoVJ9V2pNiJ5GJ0KRSxjQYUsxVI8p) — installs on any Android device configured for sideloading.

---

## Getting Started (Local Development)

1. **Clone & install:** `git clone https://github.com/razaimtiaz403/testing.git && cd testing`
2. **Fetch packages:** `flutter pub get`
3. **Run the app:** `flutter run` (select a device or emulator when prompted)
4. **Build release APK:** `flutter build apk --release` (outputs to `build/app/outputs/flutter-apk/`)

---

## Contact

For any follow-up questions about the implementation or review materials, please reach out via the contact information shared during the interview process.



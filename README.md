# RTW – Revive The World (Flutter, Android)

Flutter UI implementation of the RTW designs: Login, Sign-up (2 steps),
Profile menu, My Trees and the bottom-navigation shell.

## Run it on your machine

Prerequisites: Git, Android Studio (Android SDK + an emulator, or a phone with
USB debugging), JDK 17+ (bundled with Android Studio).

```bash
# 1. Install FVM (once) – pins the exact Flutter version for everyone
dart pub global activate fvm        # or: brew install fvm
#    (needs a Dart/Flutter install first; see https://fvm.app/documentation/getting-started/installation)

# 2. In this folder – downloads Flutter 3.47.9 (from .fvmrc)
cd rtw_app
fvm install
fvm flutter pub get

# 3. Accept Android licences (once)
fvm flutter doctor --android-licenses

# 4. Run on a connected device / emulator
fvm flutter devices
fvm flutter run
```

Don't want FVM? Install Flutter 3.47.9 (Dart 3.13.7) yourself and use `flutter`
instead of `fvm flutter`.

## Build the APK

```bash
fvm flutter build apk --release
# output: build/app/outputs/flutter-apk/app-release.apk
# smaller per-CPU files: fvm flutter build apk --release --split-per-abi
```

## Tests / lint

```bash
fvm flutter analyze
fvm flutter test
```

## Project structure

```
lib/
  main.dart, app.dart          app bootstrap, global providers, MaterialApp
  core/
    theme/                     colours, text styles, ThemeData
    constants/                 assets, spacing/radius values
    routes/                    route names, router, shared page transition
    widgets/                   reusable widgets (button, text field, glass card,
                               header, pressable animation, space background)
  features/<feature>/
    providers/                 state (ChangeNotifier + Provider)
    views/                     screens
    widgets/                   widgets only used by that feature
    models/                    data classes
```

Features: `auth` (login, sign-up), `profile`, `trees`, `shell` (bottom nav,
placeholders).

## Notes

- Fonts (Inter, Roboto) and images are bundled in `assets/` – no internet needed.
- Screens without a supplied design (Home, Challenges, Rewards, Store, My Impact,
  Friends, Leaderboard, Help, Settings, Add tree, tree detail) open a simple
  "Coming soon" placeholder.
- Trees and the user profile use sample data; only the first three trees come
  from the design.
- Design reference images are in `../design/`.

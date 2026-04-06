# ECL Exam Prep (Flutter MVP)

English language exam preparation **MVP** using **dummy data only**.

## Features

- **Splash** screen and routed navigation (GoRouter)
- **Dashboard** with weekly chart and recommended modules
- **Exam list** with category filtering
- **Quiz session** (5-question dummy bank) with a **30s timer per question**
- **Results** summary + per-question review
- **Theme mode** switcher (System / Light / Dark)

## Tech stack

- Flutter (Dart SDK constraint in `pubspec.yaml`: `>=3.5.0 <4.0.0`)
- Riverpod (`flutter_riverpod`)
- GoRouter (`go_router`)
- Charts: `fl_chart`
- Animation: `lottie`
- Fonts: `google_fonts`

## Getting started (Windows)

1. Install Flutter (stable) and Android Studio (or VS Code) following Flutter docs.
2. If this repo does not include platform folders (`android/`, `ios/`, `windows/`, etc.), generate them once:

```powershell
flutter create .
```

3. From this project directory:

```powershell
flutter pub get
flutter run
```

Optional quality checks:

```powershell
flutter analyze
flutter test
```

## Project structure

- `lib/main.dart`: app entrypoint
- `lib/app.dart`: `MaterialApp.router` + theme wiring
- `lib/router/app_router.dart`: routes and tab shell
- `lib/screens/`: UI screens
- `lib/providers/`: Riverpod state (theme, filters, quiz session)
- `lib/data/dummy_data.dart`: all dummy content (exams, questions, profile, charts)
- `assets/lottie/`: bundled animations

## Notes / limitations

- This is a **demo MVP**: no persistence, auth, backend, or real exam content.
- Quiz questions are shared across all modules (see `lib/data/dummy_data.dart`).

## AI-assisted code traceability

This project contains **AI-assisted implementation**. One explicit marker is present in:

- `lib/main.dart`: `// (AI-assisted implementation for traceability.)`

If you initialize a git repository later, keep AI-assisted changes identifiable in commit messages (e.g., prefix with `AI:`) to maintain traceability.


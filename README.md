# Expense Tracker

A Flutter expense tracking app built with **Clean Architecture**, **BLoC**, and **Functional Programming** (Dartz). It supports manual expense entry, AI-powered receipt scanning (OCR via Gemini), spending analytics, and AI-generated financial insights.

## Features

- Add, update, delete, and list expenses with pagination
- Local persistence via SQLite (`sqflite`)
- AI-powered receipt scanning — snap/upload a receipt and auto-fill expense details
- Spending analytics with charts (`fl_chart`)
- AI-generated spending insights via Google Gemini

## Tech Stack

- **Flutter** / Dart
- **flutter_bloc** — state management
- **get_it** — dependency injection
- **dartz** — functional programming (`Either<Failure, Success>`)
- **equatable** — value equality
- **sqflite** — local database
- **google_generative_ai** — Gemini AI client (receipt OCR + insights)
- **go_router** — navigation
- **image_picker**, **fl_chart**, **intl**, **uuid**

## Architecture

This project follows **Feature-First Clean Architecture** with three layers per feature:

```
lib/
├── core/                     # Shared code: config, theme, DI, database, services, widgets, utils
│   ├── constants/
│   ├── database/
│   ├── error/
│   ├── routes/
│   ├── services/
│   │   └── ai/                # Gemini AI client
│   ├── theme/
│   ├── usecase/
│   └── widgets/
│
├── features/
│   └── expense/
│       ├── data/               # Models, datasources, repository implementations
│       ├── domain/             # Entities, repository contracts, usecases
│       └── presentation/       # Bloc, pages, widgets
│
├── injection_container.dart    # GetIt dependency registration
└── main.dart
```

**Data flow:** `UI → Bloc → UseCase → Repository → Datasource`

- **Presentation** never calls APIs, touches the database, or contains business logic.
- **Domain** has no Flutter dependency — pure Dart entities, repository contracts, and single-purpose usecases.
- **Data** implements repositories, models, local DB access, and the AI/OCR service.
- Errors flow up as `Failure` (via `Either`) from Datasource → Repository → UseCase → Bloc → UI; UI only displays the error, never handles exceptions directly.

## Prerequisites

- [Flutter SDK](https://docs.flutter.dev/get-started/install) (Dart SDK `^3.11.5`, see `pubspec.yaml`)
- A configured iOS/Android setup (Xcode / Android Studio) or a connected device/emulator
- A Google Gemini API key from [Google AI Studio](https://aistudio.google.com/) (required for receipt scanning and AI insights)

## Setup

1. Clone the repository and navigate into the project directory.
2. Install dependencies:

   ```bash
   flutter pub get
   ```

3. (iOS only) Install CocoaPods dependencies:

   ```bash
   cd ios && pod install && cd ..
   ```

## Running the Project

The app reads the Gemini API key at build/run time via a **compile-time environment variable** (`String.fromEnvironment`), defined in [`lib/core/constants/app_config.dart`](lib/core/constants/app_config.dart). Pass it using `--dart-define`:

```bash
flutter run --dart-define=GEMINI_API_KEY=your_gemini_api_key_here
```

To target a specific device:

```bash
flutter run -d <device_id> --dart-define=GEMINI_API_KEY=your_gemini_api_key_here
```

### Building for release

```bash
# Android
flutter build apk --dart-define=GEMINI_API_KEY=your_gemini_api_key_here

# iOS
flutter build ios --dart-define=GEMINI_API_KEY=your_gemini_api_key_here
```

> If `GEMINI_API_KEY` is not provided, the app still runs but AI-powered receipt scanning and spending insights will not work (the key defaults to an empty string).

### Optional: using a `--dart-define-from-file`

Instead of passing the key inline, you can store it in a JSON file (kept out of version control) and reference it:

```json
// env.json
{
  "GEMINI_API_KEY": "your_gemini_api_key_here"
}
```

```bash
flutter run --dart-define-from-file=env.json
```

## Testing

```bash
flutter test
```

## Project Conventions

- No hardcoded strings, colors, text styles, or dimensions — all UI constants live in `core/` (`AppStrings`, `AppColors`, `AppTextStyles`, `AppDimensions`, `AppAssets`).
- Every UseCase performs exactly one action (e.g. `AddExpense`, `ScanReceipt`, `GenerateInsights`).
- All dependencies are registered in `injection_container.dart` via GetIt — never instantiated directly inside widgets.

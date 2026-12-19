# prasanth-portfolio

Responsive Flutter portfolio application for **Web, Android, and iOS** built with Feature-First Clean Architecture and BLoC/Cubit state management.

## Features
- **Instant Dark / Light Mode** (`ThemeCubit`)
- **Interactive Portfolio Sections** (Hero Banner, Projects, Skills, Experience & Education, Contact)
- **Embedded PDF Resume Viewer & Preview Modal**
- **Responsive Multi-Platform Layout** (Web, Android, iOS)

## Architecture
- `lib/core/` — Shared constants, dependency injection (`InjectionContainer`), theme, utilities, and reusable widgets
- `lib/features/portfolio/` — `domain`, `data`, and `presentation` (BLoC/Cubit, pages, widgets)
- `lib/features/resume/` — Resume PDF viewer modal
- `lib/features/contact/` — Contact cubit and section
- `lib/features/splash/` — Startup splash overlay

## Getting Started
```bash
flutter pub get
flutter run
```

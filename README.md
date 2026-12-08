# DocDiff

A cross-platform Flutter app for comparing two versions of a PDF document.

## Current status

Work in progress. The upload screen is done; the comparison engine is next.

- [x] Responsive home screen (mobile / tablet / desktop)
- [x] PDF selection with size validation (max 50 MB)
- [ ] State management with Cubit
- [ ] File-level comparison (SHA-256)
- [ ] Page-by-page visual diff
- [ ] Results screen
- [ ] Arabic / English localization

## Tech stack

Flutter, Dart, file_picker, flutter_svg, dotted_border, IBM Plex Sans / IBM Plex Sans Arabic.

## Project structure

lib/
├── core/utils/            # shared helpers (breakpoints, colors, adaptive layout)
└── features/comparison/
    └── presentation/      # views and widgets

## Getting started

    flutter pub get
    flutter run -d windows   # or macos / linux / chrome / android
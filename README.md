# Roam — Flutter Travel App UI

A clean, photo-forward travel discovery UI built with Flutter and Material 3. Designed with a warm editorial palette, real destination photography, and smooth Hero transitions.

## Features

- **Explore & Search**: Filter curated destinations by keyword or category (`Coastal`, `Mountain`, `Culture`, `Culinary`) alongside a featured carousel.
- **Destination Detail**: Collapsible `SliverAppBar` with Hero transitions, quick trip stats, overview, and highlights.
- **Saved Shortlist**: Save and revisit favorite destinations with a live navigation badge.

## Project Structure

```text
lib/
├── main.dart
├── theme/
│   └── app_theme.dart
├── models/
│   └── destination.dart
├── data/
│   └── mock_destinations.dart
├── widgets/
│   ├── category_pill_bar.dart
│   ├── destination_card.dart
│   ├── featured_carousel.dart
│   └── place_artwork.dart
└── screens/
    ├── home_shell.dart
    ├── explore_screen.dart
    ├── destination_detail_screen.dart
    └── saved_screen.dart
```

## Getting Started

```bash
flutter pub get
flutter run
```

Run static analysis and tests:

```bash
flutter analyze
flutter test
```

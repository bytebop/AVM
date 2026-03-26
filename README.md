# anesthesia_volume_manager

Intraoperative Volume manager for anesthesiologists

## Web deployment

The app now supports Flutter Web without changing the native Android storage path.

Local web build:

```bash
flutter pub get
flutter build web --release --no-wasm-dry-run
```

GitHub Pages deployment:

1. Push the repository to GitHub.
2. Keep the default branch as `main` or adjust `.github/workflows/deploy_web.yml`.
3. In GitHub, open `Settings > Pages` and set the source to `GitHub Actions`.
4. Push to `main` or run the workflow manually from `Actions`.

The workflow builds the app with the correct `--base-href` for the repository name and publishes `build/web` to GitHub Pages.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Lab: Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Cookbook: Useful Flutter samples](https://docs.flutter.dev/cookbook)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.

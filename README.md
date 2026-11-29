# তাফহীমুল কুরআন — Android host

This folder is a Flutter host for the verified offline reader
`assets/tafheemul-quran-v2.html`. All Quran/Tafsir UI and data live in that
single bundled HTML file; `lib/main.dart` only provides a secure offline
WebView shell (no network navigation, back handling, branding theme).

- Application/package id: `bd.tafheemulquran.app`
- Version: `2.0.0+2`
- Developer credit: Gazi Sayem Uddin Samir

## Local checks

```powershell
flutter pub get
flutter analyze
flutter test
```

## Before building a release

A signed APK/AAB requires JDK 17, Android SDK + platform tools, accepted SDK
licenses and a release keystore. These are **not installed/configured in this
environment**, so no signed artifact is claimed here.

See `../README_BUILD.md` for the exact build/signing steps and `../TEST_REPORT.md`
for verification results.

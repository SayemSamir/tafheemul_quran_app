# Tafheemul Quran App

A cross-platform **Flutter** application hosting the verified offline reader (`assets/tafheemul-quran-v2.html`) with a clean, responsive interface across **Windows (`x64`)** and **Android**. All Quran and Tafsir UI and data live in the single bundled `assets/tafheemul-quran-v2.html` file, while `lib/main.dart` provides a secure offline WebView shell (with no external network navigation, back navigation handling, and branding theme).

- **Repository:** `https://github.com/SayemSamir/tafheemul_quran_app`
- **Releases Page:** `https://github.com/SayemSamir/tafheemul_quran_app/releases`
- **Current Release Target:** `Tafheemul Quran v1.0.0`
- **Android Application / Package ID:** `bd.tafheemulquran.app`
- **Android Version Metadata:** `2.0.0+2`
- **Developer:** Gazi Sayem Uddin Samir

---

## Overview & Architecture

* **Offline Reader Core (`assets/tafheemul-quran-v2.html`):** Contains the complete Quran and Tafsir interface and data bundled as an asset alongside fonts, shaders, and supporting files.
* **Flutter Shell (`lib/main.dart`):** Loads the offline reader securely without external network navigation, manages back navigation behavior, and applies the application branding theme.
* **Platform Targets:** Configured for cross-platform Flutter development covering Android and Windows (`x64`).
* **Source vs. Build Artifacts:** Source code and assets are version-controlled in Git (`main` branch), while compiled `.zip` and `.apk` release packages are distributed via GitHub Releases rather than tracked as raw build outputs in Git.

---

## Project Structure

* `lib/` — Main Flutter application shell (`main.dart`, navigation/back handling, branding/theme logic).
* `assets/` — Bundled offline reader (`tafheemul-quran-v2.html`) and related static assets/fonts/shaders.
* `android/` — Android host configuration, Gradle setup (`build.gradle.kts`, `settings.gradle.kts`, `gradle.properties`), `AndroidManifest.xml`, and launcher/splash resources.
* `tools/` — Helper scripts (such as `make_brand_assets.py` for generating brand assets).
* `test/` — Automated tests (`widget_test.dart`).
* `pubspec.yaml` & `pubspec.lock` — Flutter dependencies, asset declarations, and version metadata.
* `.gitignore` — Excludes local build directories, caches, and unwanted artifacts from Git tracking.

---

## Local Checks & Development Setup

### Prerequisites
* **Flutter SDK:** Installed and configured in your system `PATH`.
* **For Android Release Builds:** Requires **JDK 17**, **Android SDK + platform tools**, accepted SDK licenses, and a release keystore. *(Note: These signing/SDK components are not assumed pre-configured in every build environment—no signed artifact is claimed unless built in a properly configured environment.)*
* **For Windows Builds:** Windows environment with required Flutter desktop build tools/workload.

### Local Verification Commands
Run these checks from the project root before committing or building:

```powershell
flutter pub get
flutter analyze
flutter test

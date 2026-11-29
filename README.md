# Tafheemul Quran App

**A Cross-Platform Offline Quran & Tafsir Reading Application**

Tafheemul Quran is a cross-platform application built with **Flutter**, designed to provide access to an offline Quran and Tafsir reading experience on **Android** and **Windows (x64)**.

The application uses a bundled HTML-based reader as its core interface and content layer, while Flutter provides the native application shell, WebView integration, navigation handling, and application branding.

The goal is to make the Quran and Tafsir reader accessible through a dedicated desktop and mobile application without requiring an internet connection to access the bundled reader.

---

## Project Information

| Item | Details |
|---|---|
| Project Name | Tafheemul Quran App |
| Application Name | Tafheemul Quran |
| Developer | Gazi Sayem Uddin Samir |
| Framework | Flutter |
| Core Reader | HTML |
| Android Package ID | `bd.tafheemulquran.app` |
| Version | `2.0.0+2` |
| Release Target | `v1.0.0` |
| Supported Platforms | Android, Windows (x64) |
| Repository | [GitHub Repository](https://github.com/SayemSamir/tafheemul_quran_app) |
| Releases | [GitHub Releases](https://github.com/SayemSamir/tafheemul_quran_app/releases) |

---

## Overview

Tafheemul Quran combines an existing offline Quran and Tafsir reader with a Flutter application shell.

Instead of rebuilding the reader interface and its content in Flutter, the project hosts the existing reader from a bundled HTML asset. Flutter manages the application environment and displays the reader through an offline WebView.

### Core Architecture

**1. Offline Reader — HTML**

The file `assets/tafheemul-quran-v2.html` serves as the primary reader. It contains the Quran and Tafsir reading interface and its bundled content.

**2. Flutter Application Shell**

The file `lib/main.dart` provides the native application layer, including:

- Offline WebView integration
- Loading the bundled reader
- Application branding and theme
- Back navigation handling
- Restriction of external network navigation

**3. Platform Integration**

The project includes platform-specific configuration for Android and Windows (x64), allowing the same core reader to run through the Flutter application.

### Architecture Diagram

```text
             Tafheemul Quran App
                      |
                 Flutter Shell
                  lib/main.dart
                      |
               Offline WebView
                      |
          assets/tafheemul-quran-v2.html
                      |
             Quran & Tafsir Reader
                      |
             Bundled Offline Content
                /           \
             Android       Windows
```

---

## Key Characteristics

- **Offline-first architecture:** The reader is bundled with the application.
- **Cross-platform approach:** Shared reader content for Android and Windows.
- **HTML-based reader:** Quran and Tafsir UI and data are hosted in the bundled HTML file.
- **Flutter integration:** Native application shell and platform integration.
- **Application branding:** Dedicated application theme and branding.
- **Navigation handling:** Back navigation is managed by the Flutter shell.
- **External navigation restrictions:** The application is designed to prevent external network navigation from the reader.

> Offline availability refers to the bundled reader and its included content. Features requiring external services or additional online resources are not implied.

---

## Technology Stack

| Technology | Purpose |
|---|---|
| Flutter | Cross-platform application framework |
| Dart | Flutter application development |
| HTML | Quran and Tafsir reader |
| WebView | Rendering the bundled offline reader |
| Android SDK | Android application integration |
| Gradle | Android build configuration |
| Python | Brand asset generation helper scripts |
| Git & GitHub | Source control and project hosting |

---

## Project Structure

```text
tafheemul_quran_app/
│
├── android/
│   ├── app/
│   ├── build.gradle.kts
│   ├── settings.gradle.kts
│   ├── gradle.properties
│   └── ...
│
├── assets/
│   ├── tafheemul-quran-v2.html
│   ├── fonts/
│   ├── shaders/
│   └── ...
│
├── lib/
│   └── main.dart
│
├── test/
│   └── widget_test.dart
│
├── tools/
│   └── make_brand_assets.py
│
├── pubspec.yaml
├── pubspec.lock
├── .gitignore
└── README.md
```

*The tree above highlights the main project components. Additional generated or platform-specific files may exist.*

---

## Requirements

Before running the project, install the required development tools.

### General Requirements

- Flutter SDK
- Dart SDK (included with Flutter)
- Git
- Visual Studio Code or Android Studio

### Android Development

For Android development and release builds:

- Android SDK
- Android SDK Platform Tools
- Android build tools
- JDK 17, where required by the configured Android Gradle setup
- Accepted Android SDK licenses

A release keystore is required for a properly signed production APK.

### Windows Development

For Windows desktop development:

- Windows 10 or later
- Visual Studio with the Desktop development with C++ workload
- Flutter Windows desktop support enabled

---

## Getting Started

### 1. Clone the Repository

```powershell
git clone https://github.com/SayemSamir/tafheemul_quran_app.git
```

### 2. Navigate to the Project

```powershell
cd tafheemul_quran_app
```

### 3. Enable Required Flutter Platforms

If platform support has not already been enabled:

```powershell
flutter config --enable-windows-desktop
```

### 4. Install Dependencies

```powershell
flutter pub get
```

### 5. Check Flutter Environment

```powershell
flutter doctor -v
```

Resolve any required environment or platform setup issues before building.

---

## Local Verification

Run the following checks from the project root before committing changes or preparing a release.

### Dependency Resolution

```powershell
flutter pub get
```

### Static Code Analysis

```powershell
flutter analyze
```

### Automated Tests

```powershell
flutter test
```

These commands help verify dependency resolution, identify code issues, and run the project's automated tests. Actual results depend on the current source code and development environment.

---

## Running the Application

### Android

Connect an Android device with USB debugging enabled, or start an Android emulator.

Check connected devices:

```powershell
flutter devices
```

Run the application:

```powershell
flutter run -d <device-id>
```

Replace `<device-id>` with the actual device identifier shown by Flutter.

### Windows (x64)

Run the Windows desktop application:

```powershell
flutter run -d windows
```

Build a Windows release:

```powershell
flutter build windows --release
```

The Windows release output is generated under:

```text
build/windows/x64/runner/Release/
```

The exact output location can vary with the Flutter version and project configuration.

---

## Android Release Build

To generate a release APK:

```powershell
flutter build apk --release
```

The standard APK output location is:

```text
build/app/outputs/flutter-apk/app-release.apk
```

### Android Application Details

```text
Application ID: bd.tafheemulquran.app
Version Name: 2.0.0
Version Code: 2
```

### Release Signing

A production release should be signed using a properly configured release keystore.

**Important:** Do not commit keystore files, passwords, or signing credentials to the public repository.

A generated APK should only be described as a signed production release after its signing configuration and signature have been verified.

---

## Repository & Release Management

The repository follows a source-first distribution approach.

### GitHub Repository

The `main` branch contains the project source code, Flutter configuration, bundled assets, and supporting scripts.

### GitHub Releases

Compiled distribution packages are intended to be published through GitHub Releases rather than committed as ordinary source files.

Release page:

https://github.com/SayemSamir/tafheemul_quran_app/releases

### Planned Release

**Tafheemul Quran v1.0.0**

Release packages may include:

- Android APK
- Windows x64 distribution ZIP
- Release notes
- Version information

Only successfully built and verified artifacts should be published as release downloads.

---

## Development Guidelines

When modifying the project, keep the following architectural considerations in mind:

1. Preserve the existing Quran and Tafsir reader content.
2. Keep the bundled HTML reader and Flutter shell correctly integrated.
3. Ensure that the reader remains accessible without an internet connection.
4. Maintain the Android and Windows platform configurations.
5. Avoid introducing unnecessary external network dependencies.
6. Test navigation and WebView behavior after making changes.
7. Run static analysis and automated tests before committing.
8. Verify release artifacts before publishing them.

---

## Limitations & Compatibility

The application is designed for Android and Windows (x64). Compatibility with other platforms, operating system versions, screen sizes, and device configurations should be verified through testing.

The offline experience depends on the resources included in the application package. External services, online content, or resources not bundled with the reader may require an internet connection and are not guaranteed to work offline.

---

## Developer

**Gazi Sayem Uddin Samir**

CSE Student | Programmer | Technology Enthusiast

- **GitHub:** [SayemSamir](https://github.com/SayemSamir)
- **Project Repository:** [Tafheemul Quran App](https://github.com/SayemSamir/tafheemul_quran_app)

---

## License

Please refer to the repository's `LICENSE` file for licensing terms.

If no `LICENSE` file is present, the project's reuse and redistribution permissions should not be assumed.

---

## Acknowledgement

This application brings an existing offline Quran and Tafsir reader into a dedicated Flutter-based cross-platform application environment.

May this project be beneficial to everyone who uses it for Quran reading and study.

**Tafheemul Quran — Bringing the Offline Reading Experience to Your Devices.**

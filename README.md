# Wa Hymn Song

Wa Hymn Song is a Flutter hymnal created for the Wa community. It provides an offline collection of hymn lyrics and responsive readings in a simple, readable interface for worship and personal use.

The repository currently includes **410 hymns** and **36 responsive readings**. All content is bundled with the app, so an internet connection is not required after installation.

## Features

- Browse hymns by number and title
- Search hymns by ID or title
- Read responsive readings in a dedicated section
- Pinch to increase or decrease the text size
- Bookmark frequently used hymns
- Quickly return to the three most recently read hymns
- Store bookmarks and reading history locally on the device
- Responsive layouts for phones and tablets
- Support for Android, iOS, web, Windows, macOS, and Linux through Flutter

## Getting started

### Prerequisites

- [Flutter SDK](https://docs.flutter.dev/get-started/install) with Dart 3.7 or later
- A configured emulator, simulator, browser, or physical device
- Platform-specific development tools for the target platform, such as Android Studio or Xcode

Check that the Flutter toolchain is ready:

```bash
flutter doctor
```

### Install and run

Clone the repository and enter the project directory:

```bash
git clone <repository-url>
cd hymn_song-main
```

Install the dependencies:

```bash
flutter pub get
```

Run the app on an available device:

```bash
flutter run
```

To choose a specific target, list the available devices and pass its ID:

```bash
flutter devices
flutter run -d <device-id>
```

For example, run the web version in Chrome with:

```bash
flutter run -d chrome
```

## Build a release

Use the command for the platform you want to distribute:

```bash
flutter build apk       # Android APK
flutter build appbundle # Android App Bundle
flutter build ios       # iOS (requires macOS and Xcode)
flutter build web       # Web
flutter build windows   # Windows
flutter build macos     # macOS
flutter build linux     # Linux
```

Generated files are written to the `build/` directory.

## Project structure

```text
assets/
  songs.json             Hymn lyrics and metadata
  responsive.json        Responsive reading content
lib/
  components/            Reusable interface components
  model/                 Song, verse, and reading data models
  pages/                 App screens
  utils/                 Colors and responsive sizing helpers
  data_save.dart         Bookmark and recent-history persistence
  fetch.dart             Bundled JSON loading
  main.dart              Application entry point
test/                    Flutter widget tests
```

## Content format

Hymns are stored in [`assets/songs.json`](assets/songs.json). Each entry follows this general structure:

```json
{
  "id": 1,
  "title": "HYMN TITLE",
  "subtitle": "Optional subtitle",
  "key": null,
  "meter": null,
  "verses": [
    {
      "verseNo": 1,
      "lines": [
        {
          "main": "Main lyric line",
          "harmony": "Optional harmony line"
        }
      ],
      "timing": "Optional timing note"
    }
  ]
}
```

Responsive readings are stored in [`assets/responsive.json`](assets/responsive.json):

```json
{
  "id": 1,
  "name": "READING NAME",
  "title": "Scripture reference or subtitle",
  "verse": [
    "First reading line",
    "Second reading line"
  ]
}
```

When changing either data file, keep it as a valid JSON array and ensure every entry has a unique numeric `id`.

## Development

Run static analysis before submitting changes:

```bash
flutter analyze
```

Format the Dart source:

```bash
dart format lib test
```

Run the test suite:

```bash
flutter test
```

## Acknowledgements

This project was created by **Ai Pao Bra** as a way to serve God and help the next generation of the Wa community worship in their language.

Special thanks to Joseph Sam Khun Nap, Yex Rong Taung, Yex Nang Bra, Sam Chin, Moe Sharr, and everyone who helped write, collect, review, and prepare the hymn lyrics.

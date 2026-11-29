# Islam App (تطبيق الإسلام)

An Arabic Flutter app for daily Islamic practice: Quran, morning and evening adhkar, adhkar after prayer, sleep and waking, duas, an electronic tasbeeh (Sabha), nasheeds, stories of the companions and a notification reminder.

Package name: `islam_app`. Firebase project: `islam-app-d8675`.

## Screenshots

Captured from the web build in headless Chrome (mobile size).

| Welcome | Home | Adhkar | Morning adhkar |
|---|---|---|---|
| ![](docs/screenshots/01-welcome.png) | ![](docs/screenshots/02-home.png) | ![](docs/screenshots/03-adhkar-menu.png) | ![](docs/screenshots/04-morning-adhkar-counter.png) |

## Features

- Quran, adhkar (morning, evening, waking, sleep, after prayer), duas, Sabha counter
- Light and dark mode, saved between launches
- Tap a dhikr counter to count down its repetitions; copy and share each dhikr
- Audio (adhkar, nasheeds, stories, ruqyah) downloaded from Firebase Storage, then played from the device
- Remote Config version check that shows an "old version" page
- Local notification reminders

## Run

```
flutter pub get
flutter run
flutter test
flutter analyze
```

Requires Flutter 3.50 or newer (Dart ^3.14).

## Structure

- `lib/pages/remembrance/remembrances_page.dart`: one shared page for morning and evening adhkar
- `lib/data/`: the adhkar and dua text
- `lib/shared/`: theme provider (dark mode)
- `lib/notifications/`: local notifications

## Firebase

`lib/firebase_options.dart` and `android/app/google-services.json` hold the Firebase client config. These values identify the project and are not secrets, but they are only safe if the project is locked down in the Firebase console:

- Restrict each API key (Android by package name and SHA-1, web by HTTP referrer, iOS by bundle ID) in Google Cloud Console.
- Review Storage rules so the audio files are read-only for the public and not writable.
- Review Remote Config and consider App Check.

To use your own project, run `flutterfire configure`.

## Release signing

Create `android/key.properties` (git-ignored) with `storeFile`, `storePassword`, `keyAlias` and `keyPassword`. Without it the release build falls back to the debug key. Change the `com.example.islam_app` application ID before publishing.

## CI

GitHub Actions runs analyze, tests, a web build and a debug APK build.

## Verification status

Checked: `flutter analyze` is clean, `flutter test` passes (adhkar data and dark mode tests), `flutter build web --release` succeeds, and the screens above were opened and the counter tapped in a browser.

Not checked: Android and iOS builds on a device, notifications, audio playback from Firebase Storage, Remote Config. In the browser run, Firebase Installations returned 403, which points at the web API key restriction or project setup.

## License

MIT, see [LICENSE](LICENSE).

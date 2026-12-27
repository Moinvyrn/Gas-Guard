# Gas Guard

A Flutter gas leak alarm app. It shows a gas sensor's live reading and raises a high-priority alert the moment a leak is reported.

![Flutter](.github/badges/flutter.svg)
![Dart](.github/badges/dart.svg)
![Firebase](.github/badges/firebase.svg)
![Platform](.github/badges/platform-android.svg)
![License: MIT](.github/badges/license-mit.svg)

<p align="center">
  <img src="docs/media/demo.gif" alt="Gas Guard demo: live sensor reading, then a leak alert" width="720">
</p>
<p align="center"><a href="docs/media/demo.mp4">Watch the full-quality video</a> · <a href="https://portfolio.mwien.com/projects/gas-guard">Project page</a></p>

## How it works

A gas sensor (the hardware side is not part of this repo) writes its reading to Firebase Realtime Database. The app listens to two values:

| Path | Type | Meaning |
|---|---|---|
| `sensor/gasLevel` | number | Current sensor reading |
| `sensor/isLeaking` | bool | `true` when a leak is detected |

When `isLeaking` turns `true`, the screen switches from a green gas meter to a red warning, a local notification fires, and the alert is saved to Firestore so it shows up in the history.

## Features

- **Live reading**: gas level and leak status update in real time from Realtime Database.
- **Instant leak alert**: a high-importance local notification ("Gas Leak Detected!") with the current gas level.
- **Push notifications**: subscribes to the `alerts` FCM topic and handles messages in the foreground, in the background and when the app is opened from a notification.
- **Alert history**: every alert is stored in the Firestore `notifications` collection and listed newest first, with a "mark all as read" action that clears the list.

## Tech stack

- Flutter / Dart
- Firebase Realtime Database (live sensor data)
- Cloud Firestore (notification history)
- Firebase Cloud Messaging (topic pushes)
- flutter_local_notifications (on-device alerts)

## Project structure

```
lib/
├── main.dart                          # Firebase init, notification setup, routes
├── firebase_options.dart              # FlutterFire-generated config
├── api/firebase_api.dart              # FCM + local notifications (foreground, background, tap)
├── services/notification_service.dart # Save, stream and clear alerts in Firestore
├── models/notification.dart           # Notification model (title, body, data, timestamp)
└── pages/
    ├── fetch_data.dart                # Main screen: live gas level and leak status
    ├── notifications.dart             # Alert history
    └── home.dart                      # Early layout placeholder (not used)
```

## Getting started

Requirements: Flutter SDK (Dart 3.5+), an Android device or emulator.

```bash
git clone https://github.com/Moinvyrn/Gas-Guard.git
cd Gas-Guard
flutter pub get
flutter run
```

The repo is wired to the original Firebase project. To run it against your own:

1. Create a Firebase project and enable Realtime Database, Firestore and Cloud Messaging.
2. Run `flutterfire configure` to regenerate `lib/firebase_options.dart` and `android/app/google-services.json`.
3. Add `sensor/gasLevel` and `sensor/isLeaking` to Realtime Database (or point your sensor at them). Set `isLeaking` to `true` to test an alert.

## About

Built by **Mueen Aly**, a mobile developer working in Flutter, Swift and Kotlin.
Portfolio: [portfolio.mwien.com](https://portfolio.mwien.com) · GitHub: [@Moinvyrn](https://github.com/Moinvyrn)

Released under the [MIT License](LICENSE).

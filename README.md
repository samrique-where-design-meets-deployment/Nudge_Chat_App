# Nudge

Nudge is a Flutter mini chat app demo with a local sign-in, a sample conversation
inbox, and interactive mock chats.

## Features

- Branded sign-in screen using the included Nudge logo.
- Demo login with a fixed set of credentials.
- Home screen with sample conversations, previews, timestamps, unread counts,
  and online indicators.
- Mock chat screens with sample messages and a message composer.
- Drawer navigation for home, settings, and logout.

## Demo account

```text
Email:    demo@chat.app
Password: chat123
```

Sign-in is validated locally; it does not use Firebase Authentication. The
inbox and initial chat messages are sample data. Messages sent in a chat are
kept in memory for that session and reset when the app restarts.

## Requirements

- Flutter SDK with Dart 3.7 or later.
- An Android, iOS, Windows, macOS, Linux, or web target supported by Flutter.

## Run the app

From the project directory:

```sh
flutter pub get
flutter run
```

To select a connected device:

```sh
flutter devices
flutter run -d <device-id>
```

## Run checks

```sh
flutter test
flutter analyze
```

## Branding asset

The Nudge logo is stored at `assets/nudge_logo.png` and is declared in
`pubspec.yaml`.

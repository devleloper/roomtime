<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="assets/brand/logo/logo-dark-1200.png">
    <img alt="RoomTime" src="assets/brand/logo/logo-light-1200.png" width="360">
  </picture>
</p>

<p align="center">
  <a href="https://github.com/devleloper/roomtime/actions/workflows/ci.yml"><img alt="CI" src="https://github.com/devleloper/roomtime/actions/workflows/ci.yml/badge.svg"></a>
  <a href="https://github.com/devleloper/roomtime/actions/workflows/codeql.yml"><img alt="CodeQL" src="https://github.com/devleloper/roomtime/actions/workflows/codeql.yml/badge.svg"></a>
  <a href="LICENSE"><img alt="License: AGPL-3.0-only" src="https://img.shields.io/badge/license-AGPL--3.0--only-blue"></a>
</p>

RoomTime is a cross-platform Flutter client for audio and video calls in small rooms — create a room without an account, share its invite link (`/r/<code>`) or 10-letter code, protect it with an optional password, and join from Web, iOS, Android, or macOS.

![RoomTime active two-participant call with Dynamic Island room badge, picture-in-picture tile, and round glass call controls](screenshots/call-2clients.png)
*Live two-participant call on the verified `v1.0.0` web build (synthetic guest session, dark glass theme).*

**Quick start:**

```bash
git clone https://github.com/devleloper/roomtime.git
cd roomtime
cp config/local.example.json config/local.json      # set API_BASE_URL to your RoomTime backend
flutter pub get
flutter run -d chrome --dart-define-from-file=config/local.json
```

This repository contains the **Flutter client** (`AGPL-3.0-only`) and the OpenAPI 3.1 contract ([`docs/api/openapi.yaml`](docs/api/openapi.yaml)). It connects to a self-hosted RoomTime backend (room API + LiveKit SFU), which is maintained separately.

## Features

- **Guest-first:** no registration; pick a display name and the app remembers it alongside your recent rooms.
- **Create a room** in one glass dialog with a custom name and an optional password.
- **Invite & join:** share an invite link (`https://<host>/r/abc-defg-hjk`) via the system share sheet or a 10-letter code; invite links open the lobby directly.
- **Glass interface:** live camera behind a glass home screen, glass dialogs, round glass call controls, a Dynamic-Island-style room badge, a draggable picture-in-picture tile, and a grid for larger rooms.
- **Lobby:** camera and microphone preview with toggles, permission-denied notices, and password entry for protected rooms.
- **In-call controls:** microphone and camera toggles, camera switching, participants dialog, desktop/web keyboard shortcuts, automatic reconnect banner, and background audio on iOS and Android.
- **Host controls:** mute a participant's microphone, remove a participant (optionally with a ban), revoke the invite and rotate the code, or end the room for everyone.
- **Accessible & bilingual:** screen-reader labels, keyboard focus/activation, 48 dp targets, large text and reduced motion support; English (`en`) and Russian (`ru`).

## Platforms

| Platform | Status in `v1.0.0` | Notes |
| --- | --- | --- |
| **Web** | Prebuilt release archive (`roomtime-web-1.0.0.tar.gz`) | Built with `--no-web-resources-cdn`; served by your RoomTime edge (`API_BASE_URL` defaults to same origin) |
| **iOS** | Build from source | iOS 15.0+ with Swift Package Manager and `PrivacyInfo.xcprivacy` |
| **Android** | Build from source | Requires your own `android/key.properties` for signed release builds |
| **macOS** | Build from source | Native desktop client (`dev.devlet.roomtime`); debug builds keep guest id in memory |

Windows and Linux are out of scope for `1.0`.

## Gallery

All screenshots below are captured from the verified `v1.0.0` web build against a local LiveKit + Redis + Go API stack using synthetic guest names (`Alex` & `Sam`) with camera/mic permissions disabled (`ru` localization):

| Home Screen (Desktop) | Create Room Dialog (Password Protected) |
| :---: | :---: |
| ![RoomTime desktop Home screen with glass Create Room button, Join by code field, and Recent Rooms section](screenshots/home-desktop.png) | ![Glass Create Room dialog with room name and masked password fields](screenshots/create-dialog.png) |

| Guest Lobby (`/r/<code>` + Password Prompt) | Mobile Home (390×844) |
| :---: | :---: |
| ![Guest Lobby showing camera/microphone permission-denied notices, display name, and room password inputs](screenshots/guest-lobby.png) | <img src="screenshots/mobile-home.png" alt="Mobile Home screen showing Create Room, Join by code, and Recent Rooms list" width="280" /> |

## Architecture

Flutter with `flutter_bloc`, `go_router`, `get_it` + `injectable`, `dio`, `livekit_client`, `freezed`, and `json_serializable`, organized into four layers:

- `core/` — build-time config, DI composition (`injection.config.dart`), router (`/r/:code`), utilities
- `domain/` — immutable entities, sealed `Failure`, `CallSession` and `MediaPreview` ports, repository contracts
- `data/` — typed Dio API client, secure storage, DTOs, LiveKit adapters
- `presentation/` — BLoC features, glass design-system widgets, theme, `l10n/`

Details: [docs/architecture.md](docs/architecture.md). Design flows: [docs/design/flows.md](docs/design/flows.md). Backend contract: [docs/api/openapi.yaml](docs/api/openapi.yaml) (OpenAPI 3.1, RFC 9457 problem details).

## Getting started

Requirements: Flutter `3.47.9` (stable), Xcode for iOS/macOS, Android SDK for Android, and a reachable RoomTime backend.

```bash
cp config/local.example.json config/local.json      # set API_BASE_URL, e.g. http://localhost:8080
flutter pub get
flutter run -d chrome --dart-define-from-file=config/local.json
```

| Platform | Command | Notes |
| --- | --- | --- |
| Web | `flutter run -d chrome --dart-define-from-file=config/local.json` | Release: `flutter build web --release --no-web-resources-cdn`; empty `API_BASE_URL` uses the serving origin |
| iOS Simulator | `flutter run -d <simulator> --dart-define-from-file=config/local.json` | iOS 15.0 or newer |
| Android emulator | `adb reverse tcp:8080 tcp:8080`, then `flutter run -d <emulator> --dart-define-from-file=config/local.json` | Or set `http://10.0.2.2:8080` |
| macOS | `flutter run -d macos --dart-define-from-file=config/local.json` | Debug builds are unsigned and keep the guest id in memory only |

Configuration reference: [config/README.md](config/README.md). Build-time values are compiled into the app — pass public URLs only, never secrets.

### Release builds

- **Android:** release signing reads `android/key.properties` (git-ignored); release tasks fail without it.
- **iOS and macOS:** configure your Apple Developer team in Xcode; bundle id is `dev.devlet.roomtime`.
- **App links:** invite links require your domain in Android `deepLinkHost` (`android/app/build.gradle.kts`), iOS Associated Domains, and `assetlinks.json` / `apple-app-site-association` on your server.

## Checks

CI runs these exact checks on every pull request (`.github/workflows/ci.yml`):

```bash
dart run build_runner build --delete-conflicting-outputs   # generated code (committed) must stay clean
dart format --output=none --set-exit-if-changed lib test integration_test
flutter analyze
flutter test
flutter build web --release --no-web-resources-cdn --dart-define-from-file=config/local.example.json
```

Integration tests run against a live backend: [integration_test/README.md](integration_test/README.md).

## Security and privacy

- TLS protects API traffic to your backend; DTLS-SRTP protects media between the client and LiveKit SFU.
- **No media end-to-end encryption in `1.0`:** the backend operator's SFU can access unencrypted call media. Optional per-room LiveKit frame encryption (key in URL fragment only) is planned for a future release.
- Passwords travel only in JSON request bodies, never in URLs or logs. Guest id, display name, recent rooms, and owner tokens are stored locally in platform secure storage. Zero analytics, ads, or third-party tracking.
- Report vulnerabilities privately per [SECURITY.md](SECURITY.md).

## Releases

Tagged releases and attested web bundles (`roomtime-web-X.Y.Z.tar.gz` + `.sha256`) are published on [GitHub Releases](https://github.com/devleloper/roomtime/releases). See [CHANGELOG.md](CHANGELOG.md).

## Contributing

Read [CONTRIBUTING.md](CONTRIBUTING.md) for development setup, CI checks, Conventional Commits, and DCO sign-off (`git commit -s`). Participation follows the [Code of Conduct](CODE_OF_CONDUCT.md).

## License

RoomTime is free software licensed under the GNU Affero General Public License v3.0 only ([`AGPL-3.0-only`](LICENSE)). Third-party components and licenses are listed in [NOTICE](NOTICE).

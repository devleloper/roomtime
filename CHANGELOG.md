# Changelog

All notable changes to the RoomTime client are documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/), and this project adheres to
[Semantic Versioning](https://semver.org/spec/v2.0.0.html). Release tags are `vX.Y.Z` and match the `version` in
`pubspec.yaml`.

## [Unreleased]

## [1.0.0] - 2026-12-16

First public release of the RoomTime client (formerly FamilyCalls).

### Added

- Room flows on the room API v1 ([docs/api/openapi.yaml](docs/api/openapi.yaml)): create a room with an optional
  password, join by 10-letter code or invite link (`/r/<code>`), lobby with device preview and password entry,
  call with host controls, reconnect, ended and error screens.
- Host controls: mute a participant's microphone, remove a participant (optionally with a ban), revoke the invite
  and issue a new code, end the room for everyone.
- Guest profile with a display name, recent rooms, and owner tokens in secure storage.
- About RoomTime dialog with open-source licenses (including Inter 4.1 SIL OFL 1.1), privacy policy, and support
  links.
- Clean architecture layers (`core`, `domain`, `data`, `presentation`) with `get_it`/`injectable`, `flutter_bloc`,
  and `go_router`; LiveKit behind a `CallSession` port.
- Accessibility inside the original custom widgets (`LiquidGlassContainer`, `LiquidBounceButton`,
  `CustomBounceButton`, `CustomTextField`, `DynamicIslandBadge`) with the same API and look: semantics, keyboard
  activation and focus, 48 dp targets, and reduced motion.
- English and Russian localization (`gen-l10n`), including camera and microphone permission prompts.
- Background audio on iOS, foreground service for calls on Android, invite links as app links and universal links.
- RoomTime brand identity: Door swing mark on brand blue `#00AEFF`, app icons, store graphics, dark splash and
  favicon for every platform, and original join/leave sounds.
- Inter 4.1 variable font for the web build (SIL Open Font License 1.1), so the web app fetches no fonts from a
  CDN; native platforms keep the system font.
- Apple privacy manifests, export compliance declaration (`ITSAppUsesNonExemptEncryption=false`), macOS signing team
  and Social Networking app category, and Android release signing from `key.properties`.

### Changed

- **Breaking:** renamed to RoomTime: Dart package `roomtime`, app ids `dev.devlet.roomtime`.
- **Breaking:** requires the room API v1; rooms are no longer identified by their name and there is no public room
  list.
- Simpler code structure: small files and widgets (`core/utils`, `core/router`, `data/network`, `data/local`,
  feature widgets), `freezed` for entities/states/events, `json_serializable` for DTOs and stored values; generated
  code is committed and CI verifies it stays up to date.
- Web release builds draw the glass effect without shaders (`GlassEffect`), keeping the same look without
  `liquid_glass_renderer`.

### Fixed

- Higher contrast on brand-blue primary dialog buttons (`#001D2F` ink label), Home buttons, and outlined text fields.
- Recent rooms store their last-joined time in UTC, preserving ordering and relative times across time zone changes.
- Debug output never prints room passwords, owner tokens, or media tokens, and malformed-response logs omit room
  codes.
- Network errors of new Dio error types map cleanly to the network failure message.

### Removed

- **Breaking:** the custom API-layer "E2EE" client and certificate pinning (transport security is TLS), user
  accounts, and authentication.
- `envied` build-time secrets, replaced by `--dart-define-from-file` with public values only.
- Previous sounds of unknown provenance, and unused `device_info_plus`, `rxdart`, `cryptography`, and
  `cupertino_icons` dependencies.

[Unreleased]: https://github.com/devleloper/roomtime/compare/v1.0.0...HEAD
[1.0.0]: https://github.com/devleloper/roomtime/releases/tag/v1.0.0

# Dependencies

Declared in **`pubspec.yaml`**. Run **`flutter pub get`** after changes.

## Direct dependencies (project)

| Package | Role in this app |
|---------|------------------|
| `flutter` | SDK, Material UI. |
| `sensors_plus` | `accelerometerEventStream()` and related types. |
| `mqtt_client` | `MqttServerClient`, publish to broker, QoS. |
| `cupertino_icons` | Optional Material/Cupertino icons. |
| `http` | Present for possible REST use; **active path** uses MQTT in `motor_controller.dart` (REST block commented). |
| `network_info_plus` | Available for future network diagnostics; not required for core MQTT flow. |

## Dev dependencies

Standard Flutter tooling: `flutter_test`, `flutter_lints`, etc. — see `pubspec.yaml`.

## Version constraints

- **`environment.sdk`** — Flutter/Dart SDK range at top of `pubspec.yaml`.
- Lockfile: **`pubspec.lock`** — commit for reproducible builds in teams.

## Platform notes

- **Android:** `INTERNET` permission in manifest for TCP to broker.
- **iOS:** Network usage; add `NSLocalNetworkUsageDescription` if you use Bonjour-style discovery (not required for raw IP).

## Related docs

- [ARCHITECTURE.md](./ARCHITECTURE.md) — how packages are used in `lib/`.
- [SETUP.md](./SETUP.md) — install and run.

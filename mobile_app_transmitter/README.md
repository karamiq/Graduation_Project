# Mobile app — gesture / accelerometer transmitter

Flutter application that reads the phone **accelerometer**, maps tilt to discrete commands (**forward, backward, left, right, stop**), and publishes **MQTT JSON** to topic **`device/xy`** for the ESP32 receiver.

**Full documentation:** **[docs/README.md](./docs/README)**

| Quick link | Topic |
|------------|--------|
| [docs/SETUP.md](./docs/SETUP.md) | Install, broker IP, run |
| [docs/CONFIGURATION.md](./docs/CONFIGURATION.md) | MQTT and threshold settings |
| [docs/TROUBLESHOOTING.md](./docs/TROUBLESHOOTING.md) | Connection and sensor issues |
| [docs/transmitter-request-flow.svg](./docs/transmitter-request-flow.svg) | Architecture diagram (SVG) |

## Features

- Live **accelerometer** values (`sensors_plus`)
- **Tilt mapping** with configurable threshold (default **2.0**)
- **MQTT** client (`mqtt_client`) — direct publish to broker (no HTTP required for default flow)
- Portrait-oriented UI

## How it works (short)

1. On startup: connect **MQTT** to your broker (IP set in `lib/motor_controller.dart`).
2. Stream **accelerometer** events; on each update, apply **Y-then-X** threshold logic.
3. Call **`sendCommand(x, y)`** with integer pairs matching the shared command table.
4. Payload **`{"x":0,"y":1}`** etc. is published to **`device/xy`** with QoS **at least once**.

## Prerequisites

- Flutter SDK (see `pubspec.yaml` `environment.sdk`)
- Physical phone recommended (working accelerometer)
- MQTT broker reachable on the **same LAN** as the phone (use the broker host’s **LAN IP**, not `localhost`)

## Run

```bash
cd mobile_app_transmitter
flutter pub get
flutter run
```

Edit **`lib/motor_controller.dart`** (`broker`, `port`, `topic`) before depending on a specific network.

## Related projects

| Component | Path |
|-----------|------|
| ESP32 firmware | `../reciver/` |
| Optional HTTP → MQTT API | `../nestjs_server/` |

## Dependencies

See **[docs/DEPENDENCIES.md](./docs/DEPENDENCIES.md)** and `pubspec.yaml`.

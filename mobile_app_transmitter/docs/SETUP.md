# Setup — Flutter transmitter

## Prerequisites

- **Flutter SDK** compatible with `pubspec.yaml` (`environment.sdk`, e.g. ^3.10).
- Physical device or emulator with **accelerometer** (emulator may simulate or lack sensor — use a real phone for reliable demos).
- Phone and MQTT broker on the **same network** (or routable path) as the broker IP you set in code.

## Install dependencies

```bash
cd mobile_app_transmitter
flutter pub get
```

## Point the app at your broker

Edit **`lib/motor_controller.dart`**:

- **`broker`** — IP address of the machine running Mosquitto (same as ESP32 `mqtt_server`).
- **`port`** — usually **1883**.

Hot restart after changes.

## Run

```bash
flutter run
```

Select a **device** when prompted. Prefer **USB or Wi-Fi debugging** on a real phone for sensor accuracy.

## Platform permissions

`sensors_plus` triggers OS permission prompts where required. If the app shows **Sensor Not Found**, the device may not expose an accelerometer or the stream failed — see `accelerometer_page.dart` dialog.

## iOS / Android

- Ensure **local network** access on iOS if broker is on LAN (Info.plist may need `NSLocalNetworkUsageDescription` for discovery; direct IP often works).
- Android: **INTERNET** permission is standard for Flutter network access.

## Verify MQTT

1. Start Mosquitto on the PC.
2. Run a subscriber in another terminal:  
   `mosquitto_sub -h <broker_ip> -p 1883 -t device/xy -v`
3. Run the app and tilt — you should see JSON lines.

## Related

- **[CONFIGURATION.md](./CONFIGURATION.md)** — broker, topic, threshold, stack alignment table.
- **[TROUBLESHOOTING.md](./TROUBLESHOOTING.md)** — MQTT and sensor issues.
- **NestJS HTTP bridge:** `nestjs_server/docs/` (optional; not required for this app’s default path).
- **ESP32:** `reciver/docs/` — must subscribe to the same topic.

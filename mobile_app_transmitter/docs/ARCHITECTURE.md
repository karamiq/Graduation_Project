# Architecture — Flutter transmitter

## Application entry

**`lib/main.dart`**

1. `WidgetsFlutterBinding.ensureInitialized()`
2. `SystemChrome.setPreferredOrientations([portraitUp, portraitDown])` — stable tilt reference for the user.
3. `runApp(MaterialApp(home: AccelerometerPage()))` — no routes beyond the single screen.

## State and lifecycle

**`AccelerometerPage`** (`accelerometer_page.dart`) is a `StatefulWidget`.

| Phase | Action |
|-------|--------|
| `initState` | `MqttMotorController.connect()` (async; sets `_mqttConnected` on success). `AccelerometerController.start(...)` begins accelerometer stream. |
| Each frame update | `_onAccelerometerUpdate`: `setState` for UI; if MQTT connected and `event != null`, run threshold logic and call motor methods. |
| `dispose` | `AccelerometerController.dispose()`, `MqttMotorController.disconnect()`. |

## Data flow (logical)

```
sensors_plus accelerometer stream
        → AccelerometerController (event, lastInterval)
        → AccelerometerPage._onAccelerometerUpdate
        → threshold + priority (Y then X)
        → MqttMotorController.forward / backward / turnRight / turnLeft / stop
        → sendCommand(x, y) → JSON publish to MQTT topic device/xy
```

## UI

- **`AccelerometerView`**: read-only display of latest `AccelerometerEvent` and optional interval ms.
- **`AppBar`**: title `Accelerometer`.

## Error handling

- Accelerometer stream **`onError`**: shows `AlertDialog` — sensor not available on this device.
- MQTT not connected: `sendCommand` returns early (logs in debug); no crash.

## Dependencies (see `pubspec.yaml`)

| Package | Role |
|---------|------|
| `sensors_plus` | Accelerometer (and related) streams. |
| `mqtt_client` | MQTT over TCP to broker. |
| `flutter` / `material.dart` | UI. |

`http` is listed in `pubspec.yaml` but the active motor path uses **MQTT** directly (`MqttMotorController`), not the commented REST client in `motor_controller.dart`.

## Coupling to the rest of the system

| Concern | Must match |
|---------|------------|
| Broker address + port | Same LAN as Mosquitto host; same as ESP32 `mqtt_server` / `mqtt_port`. |
| Topic | **`device/xy`** (see `motor_controller.dart`). |
| JSON shape | `{"x": int, "y": int}` — same as Nest `POST /mqtt/send` and ESP32 `callback`. |

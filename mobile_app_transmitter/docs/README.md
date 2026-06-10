# Mobile transmitter (Flutter) — documentation index

The **mobile_app_transmitter** app reads the device **accelerometer**, maps tilt to discrete motor commands, and **publishes MQTT JSON** on topic **`device/xy`** (same as ESP32 firmware and Nest command topic).

**Start here:** [SETUP.md](./SETUP.md) — install, broker IP, run.

---

## Diagrams

| File | Description |
|------|-------------|
| [transmitter-request-flow.svg](./transmitter-request-flow.svg) | **Rev 2** — Full SVG: `lib/` file names on boxes, flow, broker, initState, numbered steps, footer. |
| [transmitter-flow.mermaid](./transmitter-flow.mermaid) | **Rev 2** — Subgraph with `AccelerometerView`, `MqttMotorController`, broker; matches written docs. |

---

## Written guides

| Document | Contents |
|----------|----------|
| [ARCHITECTURE.md](./ARCHITECTURE.md) | App entry, widgets, `lib/` map, data flow, dependencies overview. |
| [SENSORS-AND-CONTROL.md](./SENSORS-AND-CONTROL.md) | Accelerometer stream, threshold **2.0**, Y-then-X priority, command table. |
| [MQTT-TRANSMITTER.md](./MQTT-TRANSMITTER.md) | `MqttMotorController`: connect, `sendCommand`, topic, QoS, commented REST path. |
| [CONFIGURATION.md](./CONFIGURATION.md) | Broker, port, topic, threshold, alignment with Nest/ESP32. |
| [DEPENDENCIES.md](./DEPENDENCIES.md) | `pubspec.yaml` packages and platform notes. |
| [SETUP.md](./SETUP.md) | `flutter pub get`, run, verify with `mosquitto_sub`. |
| [TROUBLESHOOTING.md](./TROUBLESHOOTING.md) | MQTT, sensor, threshold, network issues. |

---

## Source map (`lib/`)

| File | Role |
|------|------|
| `main.dart` | `WidgetsFlutterBinding`, portrait lock, `MaterialApp` → `AccelerometerPage`. |
| `accelerometer_page.dart` | Wires controller + MQTT; maps tilt to `forward` / `backward` / `turn*` / `stop`. |
| `accelerometer_controller.dart` | Subscribes to `accelerometerEventStream()` from `sensors_plus`. |
| `accelerometer_view.dart` | Displays live X/Y (and interval). |
| `motor_controller.dart` | `MqttMotorController`: broker, topic `device/xy`, JSON publish. |

---

## Related documentation

| Project | Path |
|---------|------|
| NestJS HTTP → MQTT bridge | `nestjs_server/docs/` |
| ESP32 receiver firmware | `reciver/docs/` |

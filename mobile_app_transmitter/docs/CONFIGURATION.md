# Configuration

## MQTT — cloud (`lib/mqtt_config.dart`)

All broker settings are in **`mqtt_config.dart`** (TLS to port **8883** by default).

| Setting | Constant | Notes |
|---------|----------|--------|
| Broker host | `brokerHost` | **Hostname only** (e.g. `abc123.s1.eu.hivemq.cloud`). No `mqtts://` prefix. |
| Port | `port` | Typically **8883** for MQTT over TLS. |
| TLS | `useTls` | `true` for cloud brokers. |
| Username / password | `username`, `password` | From your MQTT provider (e.g. HiveMQ Cloud cluster credentials). |
| Topic | `topic` | Default `device/xy` — **must match** NestJS `MQTT_TOPIC_ESP32_COMMANDS` and ESP32 `topic`. |
| Client ID | `clientId` | Change if multiple phones connect with the same broker rules. |

Motor commands are sent from **`motor_controller.dart`**, which imports `mqtt_config.dart`.

## Control logic (`lib/accelerometer_page.dart`)

| Setting | Value | Notes |
|---------|-------|--------|
| Tilt threshold | `2.0` | Adjust sensitivity. |
| Axis priority | Y then X | Forward/back before left/right. |

## Alignment checklist (full stack)

| Parameter | Flutter | NestJS | ESP32 |
|-----------|---------|--------|--------|
| Command topic | `MqttConfig.topic` | `MQTT_TOPIC_ESP32_COMMANDS` | `topic` |
| Broker | host + TLS + port in `mqtt_config` | `MQTT_BROKER_URL` | `mqtt_server` / `mqtt_port` |
| Auth | `username` / `password` | `MQTT_USERNAME` / `MQTT_PASSWORD` | `mqtt_user` / `mqtt_pass` |

## Optional: build-time overrides

You can later switch to `--dart-define` or a secrets file; the single source of truth is **`mqtt_config.dart`** for this project.

# MQTT transmitter (`MqttMotorController`)

Source: **`lib/motor_controller.dart`**

## Class: `MqttMotorController`

### Connection fields (edit for your LAN)

| Field | Default in code | Purpose |
|-------|-----------------|--------|
| `broker` | Host IP string (e.g. `192.168.0.x`) | MQTT broker hostname or IP. **Must be reachable** from the phone’s Wi-Fi. |
| `port` | `1883` | Standard MQTT port (unless broker uses another). |
| `topic` | `device/xy` | Publish topic — **must match** ESP32 subscribe and Nest `MQTT_TOPIC_ESP32_COMMANDS`. |

### Client identity

- **`MqttServerClient(broker, 'flutter_client')`** — client id `flutter_client`. Change if multiple phones connect simultaneously (each id should be unique on the broker).

### `connect()`

- Sets `port`, `keepAlivePeriod` (60 s), optional `onConnected` / `onDisconnected` debug prints.
- **`await client.connect()`** — throws on failure; catch logs and disconnects.

### `sendCommand(int x, int y)`

1. If **`MqttConnectionState.connected`** is false → log and **return** (no publish).
2. **`payload = jsonEncode({'x': x, 'y': y})`** — Dart maps become JSON numbers.
3. **`publishMessage(topic, MqttQos.atLeastOnce, payload)`** — **QoS 1** (at least once).

### Convenience methods

All delegate to **`sendCommand`** with the fixed pairs:

- `forward()` → `(0, 1)`
- `backward()` → `(0, -1)`
- `turnRight()` → `(1, 0)`
- `turnLeft()` → `(-1, 0)`
- `stop()` → `(0, 0)`

### `disconnect()`

- Calls **`client.disconnect()`** — invoke from `dispose()` of the page.

## Commented REST alternative

The file contains a commented **`RestAPIMotorController`** sketch that would **`POST`** to Nest **`/mqtt/send`**. The **active** implementation is **direct MQTT**, not HTTP.

## Security note

- No TLS in default client setup — **plain MQTT** on LAN only for lab use.
- Broker IP is **hardcoded** — change per environment or refactor to `flutter_dotenv` / build flavors for production.

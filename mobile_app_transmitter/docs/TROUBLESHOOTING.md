# Troubleshooting — Flutter transmitter

## MQTT never connects

**Symptoms:** Debug console shows connection failed; robot never moves.

**Checks:**

1. **Same network** — Phone Wi-Fi must reach the broker host (same subnet or routed).
2. **Correct broker IP** — Use the PC’s **LAN IP**, not `127.0.0.1` / `localhost` (that would point to the phone itself).
3. **Mosquitto running** — On the broker machine: `lsof -i :1883` or broker logs.
4. **Firewall** — Allow inbound **TCP 1883** on the broker host from the phone’s IP.

## Commands not sent (silent)

**Symptoms:** No `Sent: {...}` in logs; motors idle.

**Checks:**

1. **`_mqttConnected`** — Connection may still be pending on first frames; wait a second after launch.
2. **`sendCommand`** returns early if not connected — see `MqttMotorController.sendCommand`.
3. **Wrong topic** — Must be `device/xy` on both sides.

## Robot moves randomly or jitters

**Cause:** Threshold too low or noisy accelerometer.

**Fix:** Raise **`threshold`** in `accelerometer_page.dart` (e.g. from `2.0` to `2.5` or `3.0`) and hot restart.

## No sensor / dialog "Sensor Not Found"

**Cause:** Device has no accelerometer or stream failed.

**Fix:** Use a **physical phone** with a working accelerometer; some emulators lack or fake sensors poorly.

## UI shows values but MQTT works only on one network

**Cause:** Broker IP is hardcoded for one LAN.

**Fix:** Change `broker` in `motor_controller.dart` when changing Wi-Fi networks, or implement `flutter_dotenv` / `--dart-define` (see [CONFIGURATION.md](./CONFIGURATION.md)).

## iOS local network

If the broker is on the LAN, ensure the app is allowed **local network** access (iOS may prompt the first time).

## Still stuck

1. Subscribe with `mosquitto_sub -h <broker_ip> -p 1883 -t device/xy -v` on a PC — confirm JSON when tilting.
2. Compare JSON with [SENSORS-AND-CONTROL.md](./SENSORS-AND-CONTROL.md) command table.

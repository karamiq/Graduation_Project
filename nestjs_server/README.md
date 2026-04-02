

# NestJS MQTT Server for ESP32 Motor Control

## Full Setup Commands

### 1. Start the Mosquitto Broker
```bash
mosquitto -c mosquitto.conf -v
```

### 2. Start NestJS Server (in a new terminal)
```bash
npm run start:dev
```

### 3. Upload ESP32 Code
Upload your Arduino code to the ESP32-S3 via Arduino IDE or PlatformIO.

---

## How to Send X, Y Commands

### Option 1: Using curl
```bash
curl -X POST http://localhost:3000/mqtt/send \
  -H "Content-Type: application/json" \
  -d '{"x":0,"y":1}'
```

### Option 2: Using mosquitto_pub directly
```bash
mosquitto_pub -h localhost -p 1883 -t "device/xy" -m '{"x":0,"y":1}'
```

### Option 3: Swagger UI
Open http://localhost:3000/docs in your browser

---

## Motor Command Values

| Action       | x  | y  | Command                  |
|--------------|----|----|--------------------------|
| **Forward**  | 0  | 1  | `'{"x":0,"y":1}'`        |
| **Backward** | 0  | -1 | `'{"x":0,"y":-1}'`       |
| **Right**    | 1  | 0  | `'{"x":1,"y":0}'`        |
| **Left**     | -1 | 0  | `'{"x":-1,"y":0}'`       |
| **Stop**     | 0  | 0  | `'{"x":0,"y":0}'`        |

---

## Troubleshooting

### Ensure only one Mosquitto broker is running
```bash
# Check running mosquitto processes
ps aux | grep mosquitto

# Kill all mosquitto and restart fresh
pkill mosquitto
mosquitto -c mosquitto.conf -v
```

### Check MQTT connections
```bash
lsof -i :1883
```

### Get your local IP (for ESP32 connection)
```bash
ifconfig | grep "inet " | grep -v 127.0.0.1
```

# Sensors and control logic

## Accelerometer pipeline

**`AccelerometerController`** (`accelerometer_controller.dart`)

- Subscribes to **`accelerometerEventStream()`** from **`sensors_plus`**.
- Stores the latest **`AccelerometerEvent`** in `event` (fields `x`, `y`, `z` — control uses **x** and **y** only).
- Computes **`lastInterval`** between sample times when spacing exceeds **20 ms** (`_ignoreDuration`) to reduce noise in displayed interval.
- On each event: invokes the **`onUpdate`** callback registered by `AccelerometerPage`.

Units are **m/s²** (typical for `sensors_plus` accelerometer on Android/iOS).

## Gesture mapping (`AccelerometerPage`)

**Constants:** `threshold = 2.0` (hardcoded in `_onAccelerometerUpdate`).

**Precondition:** `_mqttConnected == true` and `_controller.event != null`.

**Priority (order of checks):**

1. If `y > threshold` → **`forward()`** → `(x=0, y=1)`
2. Else if `y < -threshold` → **`backward()`** → `(0, -1)`
3. Else if `x > threshold` → **`turnRight()`** → `(1, 0)`
4. Else if `x < -threshold` → **`turnLeft()`** → `(-1, 0)`
5. Else → **`stop()`** → `(0, 0)`

So **Y** (tilt forward/back) wins over **X** (left/right) when both exceed thresholds; only one command per update.

## Command table (integers)

| Action   | x  | y   |
|----------|----|-----|
| Forward  | 0  | 1   |
| Backward | 0  | -1  |
| Right    | 1  | 0   |
| Left     | -1 | 0   |
| Stop     | 0  | 0   |

These values are **encoded inside** `MqttMotorController` convenience methods, which call **`sendCommand(x, y)`**.

## Tuning

- Increase **threshold** if the robot jitters or triggers on small hand shake.
- Decrease **threshold** if you need higher sensitivity (may increase noise).
- Holding the phone at a different resting angle shifts the baseline; the dead band (near zero) maps to **stop**.

## Display

**`AccelerometerView`** shows raw values for debugging and demos; it does **not** drive MQTT by itself — the parent **`AccelerometerPage`** does.

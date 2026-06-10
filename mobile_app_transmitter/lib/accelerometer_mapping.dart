/// Maps tilt (m/s²) to MQTT payload range **−128 … 127** (signed int8-style).
class AccelerometerMapping {
  AccelerometerMapping._();

  /// Magnitude of acceleration at which output reaches ±127 (tune to taste).
  static const double fullTiltMetersPerSecondSquared = 9.0;

  /// Dead zone (m/s²): no drive until |axis| exceeds this — same idea as the former `2.0` threshold.
  static const double threshold = 2.0;

  /// Returns lateral [x] and forward [y] in −128…127 (phone axes, m/s² → speed).
  static ({int x, int y}) mapToInt8Pair(double ax, double ay) {
    return (x: _mapAxis(ax), y: _mapAxis(ay));
  }

  /// UI hint: dominant axis of [x] / [y] (after mapping). Uses |y| vs |x|; ties prefer forward/back.
  static String directionLabel(int x, int y) {
    if (x == 0 && y == 0) return 'STOP';
    final ax = x.abs();
    final ay = y.abs();
    if (ay >= ax) {
      return y > 0 ? 'Reverse' : 'Forward';
    }
    return x > 0 ? 'Right' : 'Left';
  }

  static int _mapAxis(double a) {
    final abs = a.abs();
    if (abs < threshold) return 0;

    final span = fullTiltMetersPerSecondSquared - threshold;
    if (span <= 0) return 0;

    final sign = a.sign;
    // From 0 at the dead-zone edge to ±127 at [fullTiltMetersPerSecondSquared].
    final mag = ((abs - threshold) / span * 127.0).clamp(0.0, 127.0);
    return (sign * mag).round().clamp(-128, 127);
  }
}

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'accelerometer_controller.dart';
import 'accelerometer_mapping.dart';
import 'accelerometer_view.dart';
import 'motor_controller.dart';
import 'widgets/gesture_remote_app_bar.dart';

class AccelerometerPage extends StatefulWidget {
  const AccelerometerPage({super.key, required this.onToggleTheme});

  final VoidCallback onToggleTheme;

  @override
  State<AccelerometerPage> createState() => _AccelerometerPageState();
}

class _AccelerometerPageState extends State<AccelerometerPage> {
  final AccelerometerController _controller = AccelerometerController();
  final MqttMotorController _motorController = MqttMotorController();
  bool _mqttConnected = false;
  bool _mqttReconnecting = false;
  /// When false, no drive commands are sent over MQTT (tilt ignored for control).
  bool _transmitting = true;

  /// Last payload sent on `device/xy`; `null` means the next sample should publish (after resume / connect).
  int? _lastSentX;
  int? _lastSentY;

  /// `sensors_plus` registers native code on Android/iOS only (not macOS/Windows/Linux desktop).
  static bool get _accelerometerSupported {
    if (kIsWeb) return false;
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
      case TargetPlatform.iOS:
        return true;
      default:
        return false;
    }
  }

  @override
  void initState() {
    super.initState();

    _motorController.onConnectionChanged = (bool connected) {
      if (!mounted) return;
      setState(() {
        _mqttConnected = connected;
        if (connected) {
          _lastSentX = null;
          _lastSentY = null;
        }
      });
    };
    _motorController.connect();

    if (_accelerometerSupported) {
      _controller.start(_onAccelerometerUpdate, _showSensorError);
    }
  }

  String _commandLabel() {
    if (!_accelerometerSupported) return 'NO SENSOR';
    if (!_transmitting) return 'TX OFF';
    final e = _controller.event;
    if (e == null) return '—';
    final p = AccelerometerMapping.mapToInt8Pair(e.x, e.y);
    return AccelerometerMapping.directionLabel(p.x, p.y);
  }

  void _onAccelerometerUpdate() {
    setState(() {});
    if (!_transmitting || !_mqttConnected || _controller.event == null) return;

    final e = _controller.event!;
    final p = AccelerometerMapping.mapToInt8Pair(e.x, e.y);
    final cx = p.x;
    final cy = p.y;

    if (_lastSentX == cx && _lastSentY == cy) return;
    _lastSentX = cx;
    _lastSentY = cy;
    _motorController.sendCommand(cx, cy);
  }

  void _stopTransmission() {
    setState(() => _transmitting = false);
    _lastSentX = 0;
    _lastSentY = 0;
    _motorController.stop();
  }

  void _resumeTransmission() {
    setState(() {
      _transmitting = true;
      _lastSentX = null;
      _lastSentY = null;
    });
  }

  Future<void> _reconnectMqtt() async {
    if (_mqttReconnecting) return;
    setState(() => _mqttReconnecting = true);
    await _motorController.reconnect();
    if (!mounted) return;
    setState(() => _mqttReconnecting = false);
  }

  void _showSensorError() {
    if (!mounted) return;

    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Sensor unavailable', style: TextStyle(fontWeight: FontWeight.w700)),
        content: const Text(
          'This device does not expose an accelerometer, or access was denied.',
          style: TextStyle(height: 1.4),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    _motorController.onConnectionChanged = null;
    _motorController.disconnect();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle(
        statusBarBrightness: isDark ? Brightness.dark : Brightness.light,
        statusBarIconBrightness: isDark ? Brightness.light : Brightness.dark,
        systemNavigationBarColor: cs.surface,
        systemNavigationBarIconBrightness: isDark ? Brightness.light : Brightness.dark,
      ),
      child: Scaffold(
        backgroundColor: cs.surface,
        appBar: GestureRemoteAppBar(onToggleTheme: widget.onToggleTheme),
        body: AccelerometerView(
          event: _controller.event,
          accelerometerSupported: _accelerometerSupported,
          mqttConnected: _mqttConnected,
          mqttReconnecting: _mqttReconnecting,
          transmitting: _transmitting,
          commandLabel: _commandLabel(),
          onStopTransmission: _stopTransmission,
          onResumeTransmission: _resumeTransmission,
          onReconnectMqtt: _reconnectMqtt,
        ),
      ),
    );
  }
}

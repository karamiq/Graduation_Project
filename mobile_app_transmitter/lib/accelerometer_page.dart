import 'package:flutter/material.dart';
import 'accelerometer_controller.dart';
import 'accelerometer_view.dart';
import 'motor_controller.dart';

class AccelerometerPage extends StatefulWidget {
  const AccelerometerPage({super.key});

  @override
  State<AccelerometerPage> createState() => _AccelerometerPageState();
}

class _AccelerometerPageState extends State<AccelerometerPage> {
  final AccelerometerController _controller = AccelerometerController();
  final MqttMotorController _motorController = MqttMotorController();
  bool _mqttConnected = false;

  @override
  void initState() {
    super.initState();

    _motorController.connect().then((_) {
      setState(() {
        _mqttConnected = true;
      });
    });

    _controller.start(_onAccelerometerUpdate, _showSensorError);
  }

  void _onAccelerometerUpdate() {
    setState(() {});
    if (_mqttConnected && _controller.event != null) {
      final x = _controller.event!.x;
      final y = _controller.event!.y;
      // Thresholds for movement (customize as needed)
      const double threshold = 2.0;
      if (y > threshold) {
        _motorController.forward();
      } else if (y < -threshold) {
        _motorController.backward();
      } else if (x > threshold) {
        _motorController.turnRight();
      } else if (x < -threshold) {
        _motorController.turnLeft();
      } else {
        _motorController.stop();
      }
    }
  }

  void _showSensorError() {
    if (!mounted) return;

    showDialog(
      context: context,
      builder: (_) => const AlertDialog(
        title: Text("Sensor Not Found"),
        content: Text("This device doesn't support Accelerometer Sensor"),
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    _motorController.disconnect();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Accelerometer')),
      body: AccelerometerView(event: _controller.event, interval: _controller.lastInterval),
    );
  }
}

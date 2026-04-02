import 'package:flutter/material.dart';
import 'package:sensors_plus/sensors_plus.dart';

class AccelerometerView extends StatelessWidget {
  final AccelerometerEvent? event;
  final int? interval;

  const AccelerometerView({super.key, required this.event, required this.interval});

  Widget _buildValue(String label, double? value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: const TextStyle(fontSize: 18)),
        Text(value?.toStringAsFixed(2) ?? '?'),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          _buildValue('X', event?.x),
          _buildValue('Y', event?.y),
          _buildValue('Z', event?.z),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Interval', style: TextStyle(fontSize: 18)),
              Text('${interval ?? '?'} ms'),
            ],
          ),
        ],
      ),
    );
  }
}

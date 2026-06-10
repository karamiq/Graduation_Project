import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class ResumeTransmissionButton extends StatelessWidget {
  final bool mqttConnected;
  final VoidCallback onPressed;
  final Color surfaceColor;

  const ResumeTransmissionButton({
    super.key,
    required this.mqttConnected,
    required this.onPressed,
    required this.surfaceColor,
  });

  static const Color _txGreen = Color(0xFF34D399);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 56,
      child: OutlinedButton.icon(
        onPressed: mqttConnected
            ? () {
                HapticFeedback.lightImpact();
                onPressed();
              }
            : null,
        style: OutlinedButton.styleFrom(
          foregroundColor: _txGreen,
          side: const BorderSide(color: _txGreen, width: 2),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          backgroundColor: surfaceColor,
        ),
        icon: const Icon(Icons.play_arrow_rounded, size: 28),
        label: Text(
          mqttConnected ? 'Resume transmission' : 'Wait for MQTT…',
          style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 16),
        ),
      ),
    );
  }
}

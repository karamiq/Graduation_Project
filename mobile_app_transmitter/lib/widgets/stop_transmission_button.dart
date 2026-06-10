import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class StopTransmissionButton extends StatelessWidget {
  final VoidCallback onPressed;

  const StopTransmissionButton({super.key, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 56,
      child: FilledButton.icon(
        onPressed: () {
          HapticFeedback.heavyImpact();
          onPressed();
        },
        style: FilledButton.styleFrom(
          backgroundColor: const Color(0xFFDC2626),
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          elevation: 0,
        ),
        icon: const Icon(Icons.stop_circle_outlined, size: 26),
        label: const Text(
          'STOP transmission',
          style: TextStyle(fontWeight: FontWeight.w800, fontSize: 16, letterSpacing: 0.3),
        ),
      ),
    );
  }
}

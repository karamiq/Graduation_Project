import 'package:flutter/material.dart';

class DesktopSensorBanner extends StatelessWidget {
  const DesktopSensorBanner({super.key});

  static const Color _amber = Color(0xFFF59E0B);

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: cs.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: _amber.withValues(alpha: 0.45)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.phone_android_rounded, color: _amber, size: 22),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              'Tilt control needs a physical Android or iPhone — desktop has no accelerometer plugin.',
              style: TextStyle(color: cs.onSurface, fontSize: 13, height: 1.4),
            ),
          ),
        ],
      ),
    );
  }
}

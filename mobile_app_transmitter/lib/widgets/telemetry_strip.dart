import 'package:flutter/material.dart';
import 'package:sensors_plus/sensors_plus.dart';

import 'telemetry_axis_card.dart';

double telemetryBarValue(double? v) {
  if (v == null) return 0.5;
  return ((v.clamp(-12.0, 12.0) + 12.0) / 24.0).clamp(0.0, 1.0);
}

class TelemetryStrip extends StatelessWidget {
  final AccelerometerEvent? event;
  final TextStyle mono;
  final Color accentA;
  final Color accentB;
  final Color surfaceContainer;
  final Color outline;
  final Color onSurfaceVariant;
  final Color barTrack;

  const TelemetryStrip({
    super.key,
    required this.event,
    required this.mono,
    required this.accentA,
    required this.accentB,
    required this.surfaceContainer,
    required this.outline,
    required this.onSurfaceVariant,
    required this.barTrack,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: TelemetryAxisCard(
            label: 'X',
            value: event?.x,
            mono: mono,
            accent: accentA,
            bar: telemetryBarValue(event?.x),
            surfaceContainer: surfaceContainer,
            outline: outline,
            onSurfaceVariant: onSurfaceVariant,
            barTrack: barTrack,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: TelemetryAxisCard(
            label: 'Y',
            value: event?.y,
            mono: mono,
            accent: accentB,
            bar: telemetryBarValue(event?.y),
            surfaceContainer: surfaceContainer,
            outline: outline,
            onSurfaceVariant: onSurfaceVariant,
            barTrack: barTrack,
          ),
        ),
      ],
    );
  }
}

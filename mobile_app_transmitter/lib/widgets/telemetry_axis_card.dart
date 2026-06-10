import 'package:flutter/material.dart';

class TelemetryAxisCard extends StatelessWidget {
  final String label;
  final double? value;
  final TextStyle mono;
  final Color accent;
  final double bar;
  final Color surfaceContainer;
  final Color outline;
  final Color onSurfaceVariant;
  final Color barTrack;

  const TelemetryAxisCard({
    super.key,
    required this.label,
    required this.value,
    required this.mono,
    required this.accent,
    required this.bar,
    required this.surfaceContainer,
    required this.outline,
    required this.onSurfaceVariant,
    required this.barTrack,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: surfaceContainer,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: outline.withValues(alpha: 0.45)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(label, style: TextStyle(color: onSurfaceVariant, fontWeight: FontWeight.w700, fontSize: 11)),
              Text(
                value != null ? value!.toStringAsFixed(2) : '—',
                style: mono.copyWith(fontSize: 15, color: accent),
              ),
            ],
          ),
          const SizedBox(height: 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(3),
            child: LinearProgressIndicator(
              value: bar,
              minHeight: 4,
              backgroundColor: barTrack,
              valueColor: AlwaysStoppedAnimation<Color>(accent.withValues(alpha: 0.85)),
            ),
          ),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';

class RemotePadGhostLabel extends StatelessWidget {
  final String text;
  final bool active;
  final Color onSurfaceVariant;
  final Color outline;

  const RemotePadGhostLabel(
    this.text, {
    super.key,
    required this.active,
    required this.onSurfaceVariant,
    required this.outline,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: TextStyle(
        fontSize: 11,
        fontWeight: FontWeight.w800,
        letterSpacing: 1,
        color: active ? onSurfaceVariant : outline.withValues(alpha: 0.65),
      ),
    );
  }
}

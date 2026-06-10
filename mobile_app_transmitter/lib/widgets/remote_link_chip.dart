import 'package:flutter/material.dart';

class RemoteLinkChip extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool active;
  final Color color;

  const RemoteLinkChip({
    super.key,
    required this.icon,
    required this.label,
    required this.active,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final muted = cs.onSurfaceVariant;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: cs.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: active ? color.withValues(alpha: 0.5) : cs.outline.withValues(alpha: 0.45)),
      ),
      child: Row(
        children: [
          Icon(icon, color: active ? color : muted, size: 20),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              label,
              style: TextStyle(
                color: active ? cs.onSurface : muted,
                fontWeight: FontWeight.w700,
                fontSize: 13,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

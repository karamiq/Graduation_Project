import 'package:flutter/material.dart';

import 'remote_pad_ghost_label.dart';

class RemotePad extends StatelessWidget {
  final String commandLabel;
  final bool transmitting;
  final TextStyle mono;
  final bool isDark;
  final Color accent;
  final Color onSurface;
  final Color onSurfaceVariant;
  final Color surfaceContainer;
  final Color outline;

  const RemotePad({
    super.key,
    required this.commandLabel,
    required this.transmitting,
    required this.mono,
    required this.isDark,
    required this.accent,
    required this.onSurface,
    required this.onSurfaceVariant,
    required this.surfaceContainer,
    required this.outline,
  });

  @override
  Widget build(BuildContext context) {
    final centerColor = transmitting ? accent : onSurfaceVariant;

    final LinearGradient grad = isDark
        ? const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF1C2128), Color(0xFF0D1117)],
          )
        : LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [surfaceContainer, Theme.of(context).colorScheme.surface],
          );

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28),
        gradient: grad,
        border: Border.all(color: outline.withValues(alpha: 0.6), width: 2),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: isDark ? 0.45 : 0.12),
            blurRadius: 24,
            offset: const Offset(0, 12),
          ),
        ],
      ),
      child: AspectRatio(
        aspectRatio: 1,
        child: Stack(
          alignment: Alignment.center,
          children: [
            Positioned(
              top: 8,
              child: RemotePadGhostLabel(
                'REV',
                active: transmitting,
                onSurfaceVariant: onSurfaceVariant,
                outline: outline,
              ),
            ),
            Positioned(
              bottom: 8,
              child: RemotePadGhostLabel(
                'FWD',
                active: transmitting,
                onSurfaceVariant: onSurfaceVariant,
                outline: outline,
              ),
            ),
            Positioned(
              left: 8,
              child: RemotePadGhostLabel(
                'RIGHT',
                active: transmitting,
                onSurfaceVariant: onSurfaceVariant,
                outline: outline,
              ),
            ),
            Positioned(
              right: 8,
              child: RemotePadGhostLabel(
                'LEFT',
                active: transmitting,
                onSurfaceVariant: onSurfaceVariant,
                outline: outline,
              ),
            ),
            Container(
              width: 140,
              height: 140,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: surfaceContainer,
                border: Border.all(color: centerColor.withValues(alpha: 0.6), width: 3),
                boxShadow: [
                  BoxShadow(
                    color: centerColor.withValues(alpha: transmitting ? 0.25 : 0.08),
                    blurRadius: 20,
                    spreadRadius: 2,
                  ),
                ],
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    transmitting ? Icons.sensors_rounded : Icons.sensors_off_rounded,
                    color: centerColor,
                    size: 36,
                  ),
                  const SizedBox(height: 8),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    child: FittedBox(
                      child: Text(
                        commandLabel,
                        style: mono.copyWith(
                          fontSize: 18,
                          color: transmitting ? onSurface : onSurfaceVariant,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

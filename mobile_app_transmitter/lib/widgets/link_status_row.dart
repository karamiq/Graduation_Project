import 'package:flutter/material.dart';

import 'remote_link_chip.dart';

class LinkStatusRow extends StatelessWidget {
  final bool mqttConnected;
  final bool transmitting;

  const LinkStatusRow({
    super.key,
    required this.mqttConnected,
    required this.transmitting,
  });

  static const Color _txGreen = Color(0xFF34D399);

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Row(
      children: [
        Expanded(
          child: RemoteLinkChip(
            icon: mqttConnected ? Icons.link_rounded : Icons.link_off_rounded,
            label: mqttConnected ? 'Link OK' : 'Link…',
            active: mqttConnected,
            color: cs.primary,
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: RemoteLinkChip(
            icon: transmitting ? Icons.rss_feed_rounded : Icons.podcasts_outlined,
            label: transmitting ? 'TX on' : 'TX off',
            active: transmitting,
            color: transmitting ? _txGreen : cs.onSurfaceVariant,
          ),
        ),
      ],
    );
  }
}

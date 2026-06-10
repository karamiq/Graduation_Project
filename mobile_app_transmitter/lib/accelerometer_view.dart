import 'package:flutter/material.dart';
import 'package:sensors_plus/sensors_plus.dart';

import 'widgets/desktop_sensor_banner.dart';
import 'widgets/link_status_row.dart';
import 'widgets/mqtt_reconnect_button.dart';
import 'widgets/remote_pad.dart';
import 'widgets/resume_transmission_button.dart';
import 'widgets/stop_transmission_button.dart';
import 'widgets/telemetry_strip.dart';

/// Remote-style UI: live tilt readout, command hint, and TX arm / stop controls.
class AccelerometerView extends StatelessWidget {
  final AccelerometerEvent? event;
  /// False on desktop/web: [sensors_plus] has no native plugin there — do not start the stream.
  final bool accelerometerSupported;
  final bool mqttConnected;
  final bool transmitting;
  final String commandLabel;
  final VoidCallback onStopTransmission;
  final VoidCallback onResumeTransmission;
  final VoidCallback onReconnectMqtt;
  final bool mqttReconnecting;

  const AccelerometerView({
    super.key,
    required this.event,
    this.accelerometerSupported = true,
    required this.mqttConnected,
    required this.transmitting,
    required this.commandLabel,
    required this.onStopTransmission,
    required this.onResumeTransmission,
    required this.onReconnectMqtt,
    this.mqttReconnecting = false,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final mono = TextStyle(
      fontFamily: 'monospace',
      fontSize: 20,
      fontWeight: FontWeight.w600,
      letterSpacing: 0.5,
      fontFeatures: const [FontFeature.tabularFigures()],
    );

    return Container(
      color: cs.surface,
      child: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              LinkStatusRow(mqttConnected: mqttConnected, transmitting: transmitting),
              const SizedBox(height: 10),
              MqttReconnectButton(
                busy: mqttReconnecting,
                onPressed: onReconnectMqtt,
              ),
              const SizedBox(height: 16),
              if (!accelerometerSupported) ...[
                const DesktopSensorBanner(),
                const SizedBox(height: 16),
              ],
              Text(
                'Remote',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      color: cs.onSurface,
                      fontWeight: FontWeight.w800,
                      letterSpacing: -0.5,
                    ),
              ),
              const SizedBox(height: 4),
              Text(
                !accelerometerSupported
                    ? 'Accelerometer is available on Android and iOS only. You can still verify the MQTT link above.'
                    : transmitting
                        ? 'Tilt to drive. Tap STOP to halt all MQTT commands.'
                        : 'Transmission off — tilt is ignored. Resume when ready.',
                style: TextStyle(color: cs.onSurfaceVariant, fontSize: 13, height: 1.35),
              ),
              const SizedBox(height: 20),
              RemotePad(
                commandLabel: commandLabel,
                transmitting: transmitting && accelerometerSupported,
                mono: mono,
                isDark: isDark,
                accent: cs.primary,
                onSurface: cs.onSurface,
                onSurfaceVariant: cs.onSurfaceVariant,
                surfaceContainer: cs.surfaceContainerHighest,
                outline: cs.outline,
              ),
              const SizedBox(height: 20),
              TelemetryStrip(
                event: event,
                mono: mono,
                accentA: cs.primary,
                accentB: const Color(0xFF34D399),
                surfaceContainer: cs.surfaceContainerHighest,
                outline: cs.outline,
                onSurfaceVariant: cs.onSurfaceVariant,
                barTrack: isDark ? const Color(0xFF21262D) : cs.surfaceContainerHigh,
              ),
              const SizedBox(height: 24),
              if (accelerometerSupported) ...[
                if (transmitting)
                  StopTransmissionButton(onPressed: onStopTransmission)
                else
                  ResumeTransmissionButton(
                    mqttConnected: mqttConnected,
                    surfaceColor: cs.surface,
                    onPressed: onResumeTransmission,
                  ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

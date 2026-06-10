/// Cloud MQTT (TLS). Replace placeholders with your broker credentials
/// (e.g. HiveMQ Cloud, EMQX Cloud — use **host only**, no `mqtts://` prefix).
class MqttConfig {
  MqttConfig._();

  /// HiveMQ Cloud — hostname only (no `mqtts://`)
  static const String brokerHost =
      '15102ad6e872458ba2ab21483e6b608e.s1.eu.hivemq.cloud';

  /// TLS MQTT port (typically 8883)
  static const int port = 8883;

  static const bool useTls = true;

  static const String username = 'karam';

  static const String password = 'Karam@2004';

  static const String topic = 'device/xy';

  static const String clientId = 'flutter_client';
}

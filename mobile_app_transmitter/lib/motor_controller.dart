import 'dart:convert';

import 'package:mqtt_client/mqtt_client.dart';
import 'package:mqtt_client/mqtt_server_client.dart';

import 'mqtt_config.dart';

class MqttMotorController {
  late MqttServerClient client;

  /// Called when the broker connection is established or lost (after [connect], or later if the socket drops).
  void Function(bool connected)? onConnectionChanged;

  /// Returns whether the client is connected after the attempt.
  Future<bool> connect() async {
    client = MqttServerClient(MqttConfig.brokerHost, MqttConfig.clientId);
    client.port = MqttConfig.port;
    client.keepAlivePeriod = 60;

    if (MqttConfig.useTls) {
      client.secure = true;
    }

    client.onConnected = () => print('Connected to MQTT');
    client.onDisconnected = () {
      print('Disconnected from MQTT');
      onConnectionChanged?.call(false);
    };

    try {
      await client.connect(MqttConfig.username, MqttConfig.password);
    } catch (e) {
      print('Connection failed: $e');
      client.disconnect();
      onConnectionChanged?.call(false);
      return false;
    }

    final ok = client.connectionStatus?.state == MqttConnectionState.connected;
    onConnectionChanged?.call(ok);
    return ok;
  }

  /// Drops the current session and runs [connect] again (same broker credentials).
  Future<bool> reconnect() async {
    try {
      client.disconnect();
    } catch (_) {}
    return connect();
  }

  void sendCommand(int x, int y) {
    if (client.connectionStatus?.state != MqttConnectionState.connected) {
      print('Not connected to MQTT');
      return;
    }

    final payload = jsonEncode({'x': x, 'y': y});
    final builder = MqttClientPayloadBuilder();
    builder.addString(payload);

    client.publishMessage(
      MqttConfig.topic,
      MqttQos.atLeastOnce,
      builder.payload!,
    );
    print('Sent: $payload');
  }

  // void forward() => sendCommand(0, 1);
  // void backward() => sendCommand(0, -1);
  // void turnRight() => sendCommand(1, 0);
  // void turnLeft() => sendCommand(-1, 0);
  void stop() => sendCommand(0, 0);

  void disconnect() {
    client.disconnect();
  }
}

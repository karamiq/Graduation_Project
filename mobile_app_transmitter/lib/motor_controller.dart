import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:mqtt_client/mqtt_client.dart';
import 'package:mqtt_client/mqtt_server_client.dart';

// class RestAPIMotorController {
//   // Replace with your server IP
//   final String serverUrl = 'http://192.168.0.207:3000';

//   Future<void> sendCommand(int x, int y) async {
//     final response = await http.post(
//       Uri.parse('$serverUrl/mqtt/send'),
//       headers: {'Content-Type': 'application/json'},
//       body: jsonEncode({'x': x, 'y': y}),
//     );

//     if (response.statusCode != 200 && response.statusCode != 201) {
//       throw Exception('Failed to send command');
//     }
//   }

//   // Convenience methods
//   Future<void> forward() => sendCommand(0, 1);
//   Future<void> backward() => sendCommand(0, -1);
//   Future<void> turnRight() => sendCommand(1, 0);
//   Future<void> turnLeft() => sendCommand(-1, 0);
//   Future<void> stop() => sendCommand(0, 0);
// }

class MqttMotorController {
  late MqttServerClient client;
  final String broker = '192.168.0.207'; // Your Mac's IP
  final int port = 1883;
  final String topic = 'device/xy';

  Future<void> connect() async {
    client = MqttServerClient(broker, 'flutter_client');
    client.port = port;
    client.keepAlivePeriod = 60;
    client.onConnected = () => print('Connected to MQTT');
    client.onDisconnected = () => print('Disconnected from MQTT');

    try {
      await client.connect();
    } catch (e) {
      print('Connection failed: $e');
      client.disconnect();
    }
  }

  void sendCommand(int x, int y) {
    if (client.connectionStatus?.state != MqttConnectionState.connected) {
      print('Not connected to MQTT');
      return;
    }

    final payload = jsonEncode({'x': x, 'y': y});
    final builder = MqttClientPayloadBuilder();
    builder.addString(payload);

    client.publishMessage(topic, MqttQos.atLeastOnce, builder.payload!);
    print('Sent: $payload');
  }

  // Convenience methods
  void forward() => sendCommand(0, 1);
  void backward() => sendCommand(0, -1);
  void turnRight() => sendCommand(1, 0);
  void turnLeft() => sendCommand(-1, 0);
  void stop() => sendCommand(0, 0);

  void disconnect() {
    client.disconnect();
  }
}

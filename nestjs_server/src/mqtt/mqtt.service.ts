import { Injectable, OnModuleInit, OnModuleDestroy, Logger } from '@nestjs/common';
import { ConfigService } from '@nestjs/config';
import * as mqtt from 'mqtt';

@Injectable()
export class MqttService implements OnModuleInit, OnModuleDestroy {
  private readonly logger = new Logger(MqttService.name);
  private client!: mqtt.MqttClient;

  private readonly brokerUrl: string;
  private readonly clientId: string;
  private readonly topicEsp32Data: string;
  private readonly topicEsp32Commands: string;

  constructor(private configService: ConfigService) {
    this.brokerUrl = this.configService.get<string>('MQTT_BROKER_URL', 'mqtt://localhost:1883');
    this.clientId = this.configService.get<string>('MQTT_CLIENT_ID', 'nestjs-server');
    this.topicEsp32Data = this.configService.get<string>('MQTT_TOPIC_ESP32_DATA', 'esp32/data');
    this.topicEsp32Commands = this.configService.get<string>('MQTT_TOPIC_ESP32_COMMANDS', 'device/xy');
  }

  onModuleInit() {
    this.connectToMqtt();
  }

  private connectToMqtt() {
    this.client = mqtt.connect(this.brokerUrl, {
      clientId: this.clientId,
      clean: true,
      reconnectPeriod: 5000, // Auto-reconnect every 5 seconds
      connectTimeout: 30000,
    });

    this.client.on('connect', () => {
      this.logger.log(`✅ MQTT Connected to ${this.brokerUrl}`);

      // Subscribe to ESP32 data topic (receive sensor data from ESP32)
      this.client.subscribe(this.topicEsp32Data, { qos: 1 }, (err) => {
        if (!err) {
          this.logger.log(`📡 Subscribed to ${this.topicEsp32Data}`);
        } else {
          this.logger.error(`❌ Failed to subscribe to ${this.topicEsp32Data}:`, err);
        }
      });
    });

    this.client.on('reconnect', () => {
      this.logger.warn('🔄 Reconnecting to MQTT broker...');
    });

    this.client.on('error', (error) => {
      this.logger.error('❌ MQTT Connection Error:', error);
    });

    this.client.on('offline', () => {
      this.logger.warn('⚠️ MQTT Client is offline');
    });

    this.client.on('close', () => {
      this.logger.warn('🔌 MQTT Connection closed');
    });

    // Listen to incoming messages from ESP32
    this.client.on('message', (topic, payload) => {
      if (topic === this.topicEsp32Data) {
        try {
          const data = JSON.parse(payload.toString());
          this.handleIncomingData(data);
        } catch (error) {
          this.logger.error('❌ Failed to parse incoming message:', error);
        }
      }
    });
  }

  onModuleDestroy() {
    if (this.client) {
      this.client.end(true);
      this.logger.log('👋 MQTT Client disconnected');
    }
  }

  // ===============================
  // PROCESS RECEIVED DATA FROM ESP32
  // ===============================
  private handleIncomingData(data: any) {
    this.logger.log(`📥 Received from ESP32: ${JSON.stringify(data)}`);

    // Process sensor data from ESP32
    // Examples: temperature, humidity, motion, etc.
    // Save to DB / forward / trigger actions / etc
  }

  // ===============================
  // SEND X,Y COMMANDS TO ESP32
  // ===============================
  sendXY(x: number, y: number) {
    if (!this.client || !this.client.connected) {
      this.logger.error('❌ Cannot send: MQTT client not connected');
      throw new Error('MQTT client not connected');
    }

    const payload = JSON.stringify({ x, y });

    this.client.publish(
      this.topicEsp32Commands,
      payload,
      { qos: 1, retain: false },
      (error) => {
        if (error) {
          this.logger.error('❌ Failed to send command:', error);
        } else {
          this.logger.log(`📤 Sent to ESP32: ${payload}`);
        }
      },
    );
  }

  // ===============================
  // UTILITY METHOD
  // ===============================
  isConnected(): boolean {
    return this.client && this.client.connected;
  }
}

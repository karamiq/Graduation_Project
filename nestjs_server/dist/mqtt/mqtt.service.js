"use strict";
var __createBinding = (this && this.__createBinding) || (Object.create ? (function(o, m, k, k2) {
    if (k2 === undefined) k2 = k;
    var desc = Object.getOwnPropertyDescriptor(m, k);
    if (!desc || ("get" in desc ? !m.__esModule : desc.writable || desc.configurable)) {
      desc = { enumerable: true, get: function() { return m[k]; } };
    }
    Object.defineProperty(o, k2, desc);
}) : (function(o, m, k, k2) {
    if (k2 === undefined) k2 = k;
    o[k2] = m[k];
}));
var __setModuleDefault = (this && this.__setModuleDefault) || (Object.create ? (function(o, v) {
    Object.defineProperty(o, "default", { enumerable: true, value: v });
}) : function(o, v) {
    o["default"] = v;
});
var __decorate = (this && this.__decorate) || function (decorators, target, key, desc) {
    var c = arguments.length, r = c < 3 ? target : desc === null ? desc = Object.getOwnPropertyDescriptor(target, key) : desc, d;
    if (typeof Reflect === "object" && typeof Reflect.decorate === "function") r = Reflect.decorate(decorators, target, key, desc);
    else for (var i = decorators.length - 1; i >= 0; i--) if (d = decorators[i]) r = (c < 3 ? d(r) : c > 3 ? d(target, key, r) : d(target, key)) || r;
    return c > 3 && r && Object.defineProperty(target, key, r), r;
};
var __importStar = (this && this.__importStar) || (function () {
    var ownKeys = function(o) {
        ownKeys = Object.getOwnPropertyNames || function (o) {
            var ar = [];
            for (var k in o) if (Object.prototype.hasOwnProperty.call(o, k)) ar[ar.length] = k;
            return ar;
        };
        return ownKeys(o);
    };
    return function (mod) {
        if (mod && mod.__esModule) return mod;
        var result = {};
        if (mod != null) for (var k = ownKeys(mod), i = 0; i < k.length; i++) if (k[i] !== "default") __createBinding(result, mod, k[i]);
        __setModuleDefault(result, mod);
        return result;
    };
})();
var __metadata = (this && this.__metadata) || function (k, v) {
    if (typeof Reflect === "object" && typeof Reflect.metadata === "function") return Reflect.metadata(k, v);
};
var MqttService_1;
Object.defineProperty(exports, "__esModule", { value: true });
exports.MqttService = void 0;
const common_1 = require("@nestjs/common");
const config_1 = require("@nestjs/config");
const mqtt = __importStar(require("mqtt"));
let MqttService = MqttService_1 = class MqttService {
    configService;
    logger = new common_1.Logger(MqttService_1.name);
    client;
    brokerUrl;
    clientId;
    topicEsp32Data;
    topicEsp32Commands;
    constructor(configService) {
        this.configService = configService;
        this.brokerUrl = this.configService.get('MQTT_BROKER_URL', 'mqtt://localhost:1883');
        this.clientId = this.configService.get('MQTT_CLIENT_ID', 'nestjs-server');
        this.topicEsp32Data = this.configService.get('MQTT_TOPIC_ESP32_DATA', 'esp32/data');
        this.topicEsp32Commands = this.configService.get('MQTT_TOPIC_ESP32_COMMANDS', 'device/xy');
    }
    onModuleInit() {
        this.connectToMqtt();
    }
    connectToMqtt() {
        this.client = mqtt.connect(this.brokerUrl, {
            clientId: this.clientId,
            clean: true,
            reconnectPeriod: 5000,
            connectTimeout: 30000,
        });
        this.client.on('connect', () => {
            this.logger.log(`✅ MQTT Connected to ${this.brokerUrl}`);
            this.client.subscribe(this.topicEsp32Data, { qos: 1 }, (err) => {
                if (!err) {
                    this.logger.log(`📡 Subscribed to ${this.topicEsp32Data}`);
                }
                else {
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
        this.client.on('message', (topic, payload) => {
            if (topic === this.topicEsp32Data) {
                try {
                    const data = JSON.parse(payload.toString());
                    this.handleIncomingData(data);
                }
                catch (error) {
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
    handleIncomingData(data) {
        this.logger.log(`📥 Received from ESP32: ${JSON.stringify(data)}`);
    }
    sendXY(x, y) {
        if (!this.client || !this.client.connected) {
            this.logger.error('❌ Cannot send: MQTT client not connected');
            throw new Error('MQTT client not connected');
        }
        const payload = JSON.stringify({ x, y });
        this.client.publish(this.topicEsp32Commands, payload, { qos: 1, retain: false }, (error) => {
            if (error) {
                this.logger.error('❌ Failed to send command:', error);
            }
            else {
                this.logger.log(`📤 Sent to ESP32: ${payload}`);
            }
        });
    }
    isConnected() {
        return this.client && this.client.connected;
    }
};
exports.MqttService = MqttService;
exports.MqttService = MqttService = MqttService_1 = __decorate([
    (0, common_1.Injectable)(),
    __metadata("design:paramtypes", [config_1.ConfigService])
], MqttService);
//# sourceMappingURL=mqtt.service.js.map
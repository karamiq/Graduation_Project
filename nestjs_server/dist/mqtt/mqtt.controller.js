"use strict";
var __decorate = (this && this.__decorate) || function (decorators, target, key, desc) {
    var c = arguments.length, r = c < 3 ? target : desc === null ? desc = Object.getOwnPropertyDescriptor(target, key) : desc, d;
    if (typeof Reflect === "object" && typeof Reflect.decorate === "function") r = Reflect.decorate(decorators, target, key, desc);
    else for (var i = decorators.length - 1; i >= 0; i--) if (d = decorators[i]) r = (c < 3 ? d(r) : c > 3 ? d(target, key, r) : d(target, key)) || r;
    return c > 3 && r && Object.defineProperty(target, key, r), r;
};
var __metadata = (this && this.__metadata) || function (k, v) {
    if (typeof Reflect === "object" && typeof Reflect.metadata === "function") return Reflect.metadata(k, v);
};
var __param = (this && this.__param) || function (paramIndex, decorator) {
    return function (target, key) { decorator(target, key, paramIndex); }
};
Object.defineProperty(exports, "__esModule", { value: true });
exports.MqttController = void 0;
const common_1 = require("@nestjs/common");
const swagger_1 = require("@nestjs/swagger");
const mqtt_service_1 = require("./mqtt.service");
const send_xy_dto_1 = require("./dto/send-xy.dto");
let MqttController = class MqttController {
    mqttService;
    constructor(mqttService) {
        this.mqttService = mqttService;
    }
    sendXY(body) {
        try {
            this.mqttService.sendXY(body.x, body.y);
            return { status: 'sent', data: body };
        }
        catch (error) {
            throw new common_1.HttpException({ status: 'error', message: error.message }, common_1.HttpStatus.SERVICE_UNAVAILABLE);
        }
    }
    getStatus() {
        return {
            connected: this.mqttService.isConnected(),
            timestamp: new Date().toISOString(),
        };
    }
};
exports.MqttController = MqttController;
__decorate([
    (0, common_1.Post)('send'),
    (0, swagger_1.ApiOperation)({
        summary: 'Send X,Y coordinates to ESP32',
        description: 'Publishes X and Y coordinate values to the ESP32 device via MQTT on the device/xy topic',
    }),
    (0, swagger_1.ApiBody)({ type: send_xy_dto_1.SendXYDto }),
    (0, swagger_1.ApiResponse)({
        status: 200,
        description: 'Command sent successfully to ESP32',
        schema: {
            example: {
                status: 'sent',
                data: { x: 100, y: 50 },
            },
        },
    }),
    (0, swagger_1.ApiResponse)({
        status: 503,
        description: 'MQTT client not connected',
        schema: {
            example: {
                status: 'error',
                message: 'MQTT client not connected',
            },
        },
    }),
    __param(0, (0, common_1.Body)()),
    __metadata("design:type", Function),
    __metadata("design:paramtypes", [send_xy_dto_1.SendXYDto]),
    __metadata("design:returntype", void 0)
], MqttController.prototype, "sendXY", null);
__decorate([
    (0, common_1.Get)('status'),
    (0, swagger_1.ApiOperation)({
        summary: 'Get MQTT connection status',
        description: 'Returns the current MQTT broker connection status and timestamp',
    }),
    (0, swagger_1.ApiResponse)({
        status: 200,
        description: 'MQTT connection status retrieved successfully',
        schema: {
            example: {
                connected: true,
                timestamp: '2026-01-19T10:52:05.000Z',
            },
        },
    }),
    __metadata("design:type", Function),
    __metadata("design:paramtypes", []),
    __metadata("design:returntype", void 0)
], MqttController.prototype, "getStatus", null);
exports.MqttController = MqttController = __decorate([
    (0, swagger_1.ApiTags)('MQTT'),
    (0, common_1.Controller)('mqtt'),
    __metadata("design:paramtypes", [mqtt_service_1.MqttService])
], MqttController);
//# sourceMappingURL=mqtt.controller.js.map
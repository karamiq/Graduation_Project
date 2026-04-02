import { Controller, Post, Body, Get, HttpException, HttpStatus } from '@nestjs/common';
import { ApiTags, ApiOperation, ApiResponse, ApiBody } from '@nestjs/swagger';
import { MqttService } from './mqtt.service';
import { SendXYDto } from './dto/send-xy.dto';

@ApiTags('MQTT')
@Controller('mqtt')
export class MqttController {
  constructor(private readonly mqttService: MqttService) { }

  @Post('send')
  @ApiOperation({
    summary: 'Send X,Y coordinates to ESP32',
    description:
      'Publishes X and Y coordinate values to the ESP32 device via MQTT on the device/xy topic',
  })
  @ApiBody({ type: SendXYDto })
  @ApiResponse({
    status: 200,
    description: 'Command sent successfully to ESP32',
    schema: {
      example: {
        status: 'sent',
        data: { x: 100, y: 50 },
      },
    },
  })
  @ApiResponse({
    status: 503,
    description: 'MQTT client not connected',
    schema: {
      example: {
        status: 'error',
        message: 'MQTT client not connected',
      },
    },
  })
  sendXY(@Body() body: SendXYDto) {
    try {
      this.mqttService.sendXY(body.x, body.y);
      return { status: 'sent', data: body };
    } catch (error) {
      throw new HttpException(
        { status: 'error', message: error.message },
        HttpStatus.SERVICE_UNAVAILABLE,
      );
    }
  }

  @Get('status')
  @ApiOperation({
    summary: 'Get MQTT connection status',
    description: 'Returns the current MQTT broker connection status and timestamp',
  })
  @ApiResponse({
    status: 200,
    description: 'MQTT connection status retrieved successfully',
    schema: {
      example: {
        connected: true,
        timestamp: '2026-01-19T10:52:05.000Z',
      },
    },
  })
  getStatus() {
    return {
      connected: this.mqttService.isConnected(),
      timestamp: new Date().toISOString(),
    };
  }
}

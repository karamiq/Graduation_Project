import { MqttService } from './mqtt.service';
import { SendXYDto } from './dto/send-xy.dto';
export declare class MqttController {
    private readonly mqttService;
    constructor(mqttService: MqttService);
    sendXY(body: SendXYDto): {
        status: string;
        data: SendXYDto;
    };
    getStatus(): {
        connected: boolean;
        timestamp: string;
    };
}

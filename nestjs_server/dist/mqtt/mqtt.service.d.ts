import { OnModuleInit, OnModuleDestroy } from '@nestjs/common';
import { ConfigService } from '@nestjs/config';
export declare class MqttService implements OnModuleInit, OnModuleDestroy {
    private configService;
    private readonly logger;
    private client;
    private readonly brokerUrl;
    private readonly clientId;
    private readonly topicEsp32Data;
    private readonly topicEsp32Commands;
    constructor(configService: ConfigService);
    onModuleInit(): void;
    private connectToMqtt;
    onModuleDestroy(): void;
    private handleIncomingData;
    sendXY(x: number, y: number): void;
    isConnected(): boolean;
}

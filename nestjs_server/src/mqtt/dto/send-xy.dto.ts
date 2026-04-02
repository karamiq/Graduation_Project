import { ApiProperty } from '@nestjs/swagger';

export class SendXYDto {
  @ApiProperty({
    description: 'X coordinate value to send to ESP32',
    example: 100,
    type: Number,
  })
  x: number;

  @ApiProperty({
    description: 'Y coordinate value to send to ESP32',
    example: 50,
    type: Number,
  })
  y: number;
}

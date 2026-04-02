import { NestFactory } from '@nestjs/core';
import { AppModule } from './app.module';
import { MicroserviceOptions, Transport } from '@nestjs/microservices';
import { SwaggerModule, DocumentBuilder } from '@nestjs/swagger';

async function bootstrap() {
  const app = await NestFactory.create(AppModule);
  // Swagger OpenAPI setup
  const config = new DocumentBuilder()
    .setTitle('NestJS Server')
    .setDescription('API documentation for the NestJS server')
    .setVersion('1.0.0')
    .build();
  const document = SwaggerModule.createDocument(app, config);
  SwaggerModule.setup('docs', app, document);


  await app.listen(3000);
  console.log(`Application is running on: ${await app.getUrl()}`);
  console.log(`Swagger docs available at: ${await app.getUrl()}/docs`);
}
bootstrap();


// # Listen on all interfaces
// listener 1883 0.0.0.0

// # Optional: allow anonymous (for testing only)
// allow_anonymous true
//mosquitto -c mosquitto.conf -v

import { NestFactory } from '@nestjs/core';
import { AppModule } from './app.module';
import { ValidationPipe, VersioningType } from '@nestjs/common';

async function bootstrap() {
  const app = await NestFactory.create(AppModule);

  // // 1. 전역 접두사 설정: /api
  // app.setGlobalPrefix('api'); 
  
  // // 2. 버전 관리 활성화 설정
  // app.enableVersioning({
  //   type: VersioningType.URI, 
  //   prefix: 'v', 
  //   defaultVersion: '1', 
  // });

  // app.useGlobalPipes(new ValidationPipe({
  //   whitelist: true, // DTO에 정의되지 않은 속성 자동 제거
  //   transform: true, // 전송된 데이터를 DTO 타입으로 자동 변환
  // }));

  await app.listen(process.env.PORT ?? 3000);
}
bootstrap();

// backend/src/users/users.module.ts (최종 형태)

import { Module } from '@nestjs/common';
import { TypeOrmModule } from '@nestjs/typeorm';
import { User } from './user.entity'; 
import { UsersService } from './users.service'; // Service import
import { UsersController } from './users.controller'; // Controller import

@Module({
  imports: [TypeOrmModule.forFeature([User])], 
  controllers: [UsersController], // Controller 등록
  providers: [UsersService],   // Service 등록
  // 다른 모듈(예: 인증 모듈)에서 UserService를 사용하려면 exports에 추가해야 함
  exports: [UsersService] 
})
export class UsersModule {}
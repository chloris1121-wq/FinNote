// backend/src/users/users.controller.ts

import { Controller, Get, Post, Body, Param, ParseIntPipe, HttpCode } from '@nestjs/common';
import { UsersService } from './users.service';
import { User } from './user.entity';
import { CreateUserDto } from './dto/create-user.dto'; // DTO import
import { NotFoundException } from '@nestjs/common';

@Controller('users') // 이 Controller의 기본 경로: /users
//@Version('1')
export class UsersController {
  constructor(private readonly usersService: UsersService) {}

  // POST /users: 사용자 생성 (회원 가입) 엔드포인트
  @Post()
  @HttpCode(201) // 성공 시 HTTP 201 Created 반환
  async create(@Body() createUserDto: CreateUserDto): Promise<User> {
    // 1. 클라이언트 요청(Body)을 DTO로 받음 (유효성 검사 자동 적용됨)
    // 2. Service에 로직을 위임하고, 결과를 클라이언트에게 반환
    console.log('dto:', createUserDto);
    return this.usersService.create(createUserDto);
  }

  // GET /users/:id: ID로 특정 사용자 조회 엔드포인트
  @Get(':id')
  // @Param('id')는 URL 경로의 id를 가져옴, ParseIntPipe는 이를 숫자로 변환
  async findOne(@Param('id', ParseIntPipe) userId: number): Promise<User> {
    const user = await this.usersService.findOneById(userId);
    
    // 사용자를 찾지 못하면 404 에러를 던집니다.
    if (!user) {
      throw new NotFoundException(`User with ID ${userId} not found`);
    }
    return user;
  }

  // GET /users: 모든 사용자 조회 (개발 및 테스트용)
  @Get()
  findAll(): Promise<User[]> {
      return this.usersService.findAll();
  }
}
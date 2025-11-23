// backend/src/users/users.service.ts

import { Injectable, InternalServerErrorException } from '@nestjs/common';
import { InjectRepository } from '@nestjs/typeorm';
import { Repository } from 'typeorm';
import { User } from './user.entity';
import { CreateUserDto } from './dto/create-user.dto'; // DTO import
import bcrypt from 'node_modules/bcryptjs';

@Injectable() // 이 클래스를 다른 곳에서 주입받을 수 있게 함
export class UsersService {
  constructor(
    // TypeORM Repository 주입: DB와의 통신을 담당
    @InjectRepository(User) 
    private usersRepository: Repository<User>,
  ) {}

  // C: 사용자 생성 (회원 가입)
  async create(createUserDto: CreateUserDto): Promise<User> {

    // 입력받은 비밀번호 hashing
    const hashedPassword = await bcrypt.hash(createUserDto.password, 10); // saltRounds = 10
    console.log('hash_test: ', hashedPassword)

    // 1. DTO 데이터를 바탕으로 User Entity 객체 생성
    const newUser = this.usersRepository.create({
      email: createUserDto.email,
      passwordHash: hashedPassword, // DB 컬럼명
      nickname: createUserDto.nickname,
    });
    console.log('hash_test: ', newUser)

    try {
      // 2. DB에 저장
      return await this.usersRepository.save(newUser);
    } catch (error) {
      // DB 에러 처리 (예: 이메일 중복 에러 등)
      throw new InternalServerErrorException('사용자 생성 중 오류가 발생했습니다.');
    }
  }

  // R: ID로 사용자 조회
  findOneById(userId: number): Promise<User | null> { 
  return this.usersRepository.findOneBy({ userId });
}

  findAll(): Promise<User[]> {
  return this.usersRepository.find(); // TypeORM의 find() 메서드 사용
}
}
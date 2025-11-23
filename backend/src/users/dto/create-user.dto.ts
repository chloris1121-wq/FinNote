// backend/src/users/dto/create-user.dto.ts

import { IsEmail, IsNotEmpty, IsString, MinLength } from 'class-validator';

export class CreateUserDto {
  // @IsEmail: 이메일 형식인지 확인
  @IsEmail({}, { message: '유효한 이메일 주소를 입력해주세요.' })
  @IsNotEmpty({ message: '이메일은 필수 입력 사항입니다.' })
  email: string;

  // @MinLength(8): 최소 8자 이상인지 확인
  @IsString()
  @MinLength(8, { message: '비밀번호는 8자 이상이어야 합니다.' })
  @IsNotEmpty({ message: '비밀번호는 필수 입력 사항입니다.' })
  password: string; // 클라이언트로부터 평문 비밀번호를 받음

  // @IsNotEmpty: 닉네임이 비어있지 않은지 확인
  @IsString()
  @IsNotEmpty({ message: '닉네임은 필수 입력 사항입니다.' })
  nickname: string;
}
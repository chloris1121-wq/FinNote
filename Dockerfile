# money-tracker/Dockerfile
FROM node:20-alpine AS development

# 컨테이너 내 작업 디렉토리 설정
WORKDIR /usr/src/app

# backend 폴더의 package.json 복사 및 종속성 설치
COPY ./backend/package*.json ./
RUN npm install

# 나머지 모든 백엔드 소스 코드 복사
COPY ./backend/ ./

# TypeScript 컴파일
RUN npm run build

# 최종 실행 환경
FROM node:20-alpine AS production

WORKDIR /usr/src/app

# 운영 환경 패키지 설치
COPY ./backend/package*.json ./
RUN npm install --omit=dev

# 빌드된 결과물 복사
COPY --from=development /usr/src/app/dist ./dist

# 애플리케이션 포트 (NestJS 기본 3000)
EXPOSE 3000

# NestJS 애플리케이션 실행 명령어
CMD ["node", "dist/main"]
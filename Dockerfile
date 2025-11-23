########################
# 1. Development Stage #
########################
FROM node:20-alpine AS development

# 작업 디렉토리
WORKDIR /usr/src/app

# 패키지 복사 & 설치
COPY ./backend/package*.json ./
RUN npm install

# 나머지 소스 코드 복사
COPY ./backend/ ./

# TypeScript 빌드
RUN npm run build

# 개발용 포트
EXPOSE 3000

# 개발용 명령어 (hot reload)
CMD ["npm", "run", "start:dev"]

########################
# 2. Production Stage  #
########################
FROM node:20-alpine AS production

WORKDIR /usr/src/app

# 운영용 패키지 설치
COPY ./backend/package*.json ./
RUN npm install --omit=dev

# 빌드된 결과물 복사
COPY --from=development /usr/src/app/dist ./dist

# 운영용 포트
EXPOSE 3000

# 운영용 실행
CMD ["node", "dist/main"]

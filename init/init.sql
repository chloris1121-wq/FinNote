-- 거래 유형 (수입/지출)
CREATE TYPE IF NOT EXISTS transaction_type AS ENUM ('income', 'expense');

-- 계좌 유형 (카드, 현금, 은행, 대출)
CREATE TYPE IF NOT EXISTS account_type AS ENUM ('card', 'cash', 'bank', 'loan');

-- 1. users 테이블
DROP TABLE IF EXISTS users CASCADE;
CREATE TABLE users (
    user_id BIGSERIAL PRIMARY KEY,
    email VARCHAR(255) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    nickname VARCHAR(50) NOT NULL,
    is_active BOOLEAN NOT NULL DEFAULT TRUE, -- 사용 여부 플래그
    created_at TIMESTAMP NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMP NOT NULL DEFAULT NOW()
);
COMMENT ON TABLE users IS '유저 정보';


-- 2. ledgers 테이블
DROP TABLE IF EXISTS ledgers CASCADE;
CREATE TABLE ledgers (
    ledger_id BIGSERIAL PRIMARY KEY,
    owner_id BIGINT NOT NULL REFERENCES users(user_id),
    name VARCHAR(50) DEFAULT '나의 가계부',
    currency VARCHAR(3) DEFAULT 'KRW',
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT NOW(),
    updated_at TIMESTAMP DEFAULT NOW()
);
COMMENT ON TABLE ledgers IS '가계부 정보';


-- 3. accounts 테이블
DROP TABLE IF EXISTS accounts CASCADE;
CREATE TABLE accounts (
    account_id BIGSERIAL PRIMARY KEY,
    ledger_id BIGINT NOT NULL REFERENCES ledgers(ledger_id),
    user_id BIGINT NOT NULL REFERENCES users(user_id),
    name VARCHAR(255) NOT NULL,
    type account_type NOT NULL,
    balance BIGINT NOT NULL DEFAULT 0,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMP NOT NULL DEFAULT NOW()
);
COMMENT ON TABLE accounts IS '가계부 별 계좌';


-- 4. categories 테이블
DROP TABLE IF EXISTS categories CASCADE;
CREATE TABLE categories (
    category_id BIGSERIAL PRIMARY KEY,
    ledger_id BIGINT NOT NULL REFERENCES ledgers(ledger_id),
    user_id BIGINT NOT NULL REFERENCES users(user_id),
    name VARCHAR(50) NOT NULL,
    type transaction_type NOT NULL,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMP NOT NULL DEFAULT NOW()
);
COMMENT ON TABLE categories IS '가계부 별 카테고리';


-- 5. transactions 테이블
DROP TABLE IF EXISTS transactions CASCADE;
CREATE TABLE transactions (
    transaction_id BIGSERIAL PRIMARY KEY,
    ledger_id BIGINT NOT NULL REFERENCES ledgers(ledger_id),
    user_id BIGINT NOT NULL REFERENCES users(user_id),
    account_id BIGINT NOT NULL REFERENCES accounts(account_id),
    category_id BIGINT NOT NULL REFERENCES categories(category_id),
    type transaction_type NOT NULL,
    amount BIGINT NOT NULL DEFAULT 0,
    action_date DATE NOT NULL DEFAULT CURRENT_DATE,
    memo VARCHAR(255),
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMP NOT NULL DEFAULT NOW()
);
COMMENT ON TABLE transactions IS '수입/지출';


-- 6. ledger_members 테이블
DROP TABLE IF EXISTS ledger_members CASCADE;
CREATE TABLE ledger_members (
    ledger_id BIGINT NOT NULL REFERENCES ledgers(ledger_id),
    user_id BIGINT NOT NULL REFERENCES users(user_id),
    joined_at TIMESTAMP NOT NULL DEFAULT NOW(),
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    PRIMARY KEY (ledger_id, user_id)
);
COMMENT ON TABLE ledger_members IS '가계부 공유 멤버 목록';


-- Fellow4U Database Schema

CREATE DATABASE IF NOT EXISTS fellow4u;
USE fellow4u;

-- ── Bảng users ──────────────────────────────────────
CREATE TABLE IF NOT EXISTS users (
  id          VARCHAR(36)  PRIMARY KEY DEFAULT (UUID()),
  email       VARCHAR(255) NOT NULL UNIQUE,
  password    VARCHAR(255) NOT NULL,
  full_name   VARCHAR(255) NOT NULL,
  role        ENUM('traveler', 'guide') DEFAULT 'traveler',
  avatar_url  TEXT,
  phone       VARCHAR(20),
  created_at  DATETIME DEFAULT CURRENT_TIMESTAMP,
  updated_at  DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- ── Bảng guide_profiles ─────────────────────────────
CREATE TABLE IF NOT EXISTS guide_profiles (
  id           VARCHAR(36)   PRIMARY KEY DEFAULT (UUID()),
  user_id      VARCHAR(36)   NOT NULL,
  bio          TEXT,
  languages    JSON,
  fee_per_hour DECIMAL(10,2) DEFAULT 0,
  avg_rating   DECIMAL(3,2)  DEFAULT 0,
  review_count INT           DEFAULT 0,
  location     VARCHAR(255),
  created_at   DATETIME      DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
);

-- ── Bảng trips ──────────────────────────────────────
CREATE TABLE IF NOT EXISTS trips (
  id            VARCHAR(36)  PRIMARY KEY DEFAULT (UUID()),
  traveler_id   VARCHAR(36)  NOT NULL,
  guide_id      VARCHAR(36),
  city          VARCHAR(255) NOT NULL,
  trip_date     DATE         NOT NULL,
  time_from     VARCHAR(20),
  time_to       VARCHAR(20),
  num_travelers INT          DEFAULT 1,
  fee           DECIMAL(10,2) DEFAULT 0,
  languages     JSON,
  attractions   JSON,
  status        ENUM('pending','confirmed','in_progress','completed','cancelled') DEFAULT 'pending',
  created_at    DATETIME     DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (traveler_id) REFERENCES users(id),
  FOREIGN KEY (guide_id)    REFERENCES users(id)
);

-- ── Bảng offers ─────────────────────────────────────
CREATE TABLE IF NOT EXISTS offers (
  id           VARCHAR(36)   PRIMARY KEY DEFAULT (UUID()),
  trip_id      VARCHAR(36)   NOT NULL,
  guide_id     VARCHAR(36)   NOT NULL,
  guide_name   VARCHAR(255),
  proposed_fee DECIMAL(10,2) DEFAULT 0,
  status       ENUM('pending','accepted','rejected') DEFAULT 'pending',
  created_at   DATETIME      DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (trip_id)  REFERENCES trips(id) ON DELETE CASCADE,
  FOREIGN KEY (guide_id) REFERENCES users(id)
);

-- ── Bảng tours ──────────────────────────────────────
CREATE TABLE IF NOT EXISTS tours (
  id           VARCHAR(36)   PRIMARY KEY DEFAULT (UUID()),
  provider_id  VARCHAR(36)   NOT NULL,
  title        VARCHAR(255)  NOT NULL,
  description  TEXT,
  price        DECIMAL(10,2) DEFAULT 0,
  duration     VARCHAR(100),
  tour_date    VARCHAR(100),
  avg_rating   DECIMAL(3,2)  DEFAULT 0,
  review_count INT           DEFAULT 0,
  image_url    TEXT,
  is_favorite  BOOLEAN       DEFAULT FALSE,
  status       ENUM('active','inactive') DEFAULT 'active',
  created_at   DATETIME      DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (provider_id) REFERENCES users(id)
);

-- ── Bảng messages ───────────────────────────────────
CREATE TABLE IF NOT EXISTS messages (
  id          VARCHAR(36)  PRIMARY KEY DEFAULT (UUID()),
  sender_id   VARCHAR(36)  NOT NULL,
  receiver_id VARCHAR(36)  NOT NULL,
  content     TEXT         NOT NULL,
  is_read     BOOLEAN      DEFAULT FALSE,
  trip_id     VARCHAR(36),
  sent_at     DATETIME     DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (sender_id)   REFERENCES users(id),
  FOREIGN KEY (receiver_id) REFERENCES users(id)
);

-- ── Bảng notifications ──────────────────────────────
CREATE TABLE IF NOT EXISTS notifications (
  id         VARCHAR(36)  PRIMARY KEY DEFAULT (UUID()),
  user_id    VARCHAR(36)  NOT NULL,
  type       VARCHAR(100) NOT NULL,
  message    TEXT         NOT NULL,
  is_read    BOOLEAN      DEFAULT FALSE,
  created_at DATETIME     DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
);

-- ── Bảng payments ───────────────────────────────────
CREATE TABLE IF NOT EXISTS payments (
  id         VARCHAR(36)   PRIMARY KEY DEFAULT (UUID()),
  trip_id    VARCHAR(36)   NOT NULL,
  payer_id   VARCHAR(36)   NOT NULL,
  amount     DECIMAL(10,2) NOT NULL,
  status     ENUM('pending','paid','refunded') DEFAULT 'pending',
  paid_at    DATETIME,
  created_at DATETIME      DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (trip_id)  REFERENCES trips(id),
  FOREIGN KEY (payer_id) REFERENCES users(id)
);

-- ── Data mẫu guides ─────────────────────────────────
INSERT INTO users (id, email, password, full_name, role) VALUES
('guide001', 'tuantran@gmail.com', '$2a$12$dummy', 'Tuan Tran', 'guide'),
('guide002', 'emmy@gmail.com',     '$2a$12$dummy', 'Emmy',      'guide'),
('guide003', 'khaiho@gmail.com',   '$2a$12$dummy', 'Khai Ho',   'guide');

INSERT INTO guide_profiles (user_id, bio, languages, fee_per_hour, avg_rating, review_count, location) VALUES
('guide001', 'Experienced local guide in Danang', '["Vietnamese","English","Korean"]', 10, 4.5, 127, 'Danang, Vietnam'),
('guide002', 'Your best guide in Hanoi',          '["Vietnamese","English"]',          12, 4.0, 89,  'Hanoi, Vietnam'),
('guide003', 'Ho Chi Minh city expert',           '["Vietnamese","English","French"]', 15, 4.8, 203, 'Ho Chi Minh, Vietnam');

-- ── Data mẫu tours ──────────────────────────────────
INSERT INTO tours (provider_id, title, price, duration, tour_date, avg_rating, review_count) VALUES
('guide001', 'Da Nang - Ba Na - Hoi An',     400, '3 days', 'Jan 30, 2024', 4.5, 450),
('guide002', 'Hanoi - Ha Long Bay',           300, '3 days', 'Feb 12, 2024', 4.3, 320),
('guide003', 'Ho Chi Minh City Tour',         200, '1 day',  'Mar 5, 2024',  4.7, 580),
('guide001', 'Hue - Danang - Hoi An Combo',  500, '4 days', 'Feb 20, 2024', 4.6, 210);

SELECT 'Database setup complete!' as message;

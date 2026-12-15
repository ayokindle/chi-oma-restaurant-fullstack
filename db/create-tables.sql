


-- TABLE 1: categories
CREATE TABLE IF NOT EXISTS categories (
  id         SERIAL PRIMARY KEY,
  name       VARCHAR(50)  NOT NULL UNIQUE,
  slug       VARCHAR(50)  NOT NULL UNIQUE,
  icon       VARCHAR(100) DEFAULT NULL,
  sort_order INT          DEFAULT 0,
  created_at TIMESTAMP    DEFAULT CURRENT_TIMESTAMP
);


-- TABLE 2: menu_items
CREATE TABLE IF NOT EXISTS menu_items (
  id           SERIAL PRIMARY KEY,
  category_id  INT            NOT NULL,
  name         VARCHAR(120)   NOT NULL,
  description  TEXT           NOT NULL,
  price        NUMERIC(6,2)   NOT NULL,
  img_src      VARCHAR(255)   NOT NULL,
  img_alt      VARCHAR(120)   NOT NULL,
  is_top_pick  BOOLEAN        DEFAULT FALSE,
  is_available BOOLEAN        DEFAULT TRUE,
  created_at   TIMESTAMP      DEFAULT CURRENT_TIMESTAMP,

  CONSTRAINT fk_menu_category
    FOREIGN KEY (category_id) REFERENCES categories(id)
    ON DELETE RESTRICT
    ON UPDATE CASCADE
);


-- TABLE 3: gallery
CREATE TABLE IF NOT EXISTS gallery (
  id         SERIAL PRIMARY KEY,
  img_src    VARCHAR(255) NOT NULL,
  img_alt    VARCHAR(120) NOT NULL,
  sort_order INT          DEFAULT 0,
  created_at TIMESTAMP    DEFAULT CURRENT_TIMESTAMP
);


-- TABLE 4: time_slots
CREATE TABLE IF NOT EXISTS time_slots (
  id         SERIAL PRIMARY KEY,
  slot_time  VARCHAR(10)  NOT NULL UNIQUE,
  sort_order INT          DEFAULT 0,
  is_active  BOOLEAN      DEFAULT TRUE
);


-- TABLE 5: reservations
CREATE TABLE IF NOT EXISTS reservations (
  id               SERIAL PRIMARY KEY,
  first_name       VARCHAR(60)  NOT NULL,
  last_name        VARCHAR(60)  NOT NULL,
  email            VARCHAR(150) NOT NULL,
  phone            VARCHAR(30)  NOT NULL,
  reservation_date DATE         NOT NULL,
  time_slot        VARCHAR(10)  NOT NULL,
  guests           SMALLINT     NOT NULL CHECK (guests BETWEEN 1 AND 20),
  special_requests TEXT         DEFAULT NULL,
  booking_ref      VARCHAR(12)  NOT NULL UNIQUE,
  status           VARCHAR(10)  NOT NULL DEFAULT 'confirmed'
  CHECK (status IN ('pending','confirmed','cancelled')),
  created_at       TIMESTAMP    DEFAULT CURRENT_TIMESTAMP
);


-- TABLE 6: feedback
CREATE TABLE IF NOT EXISTS feedback (
  id         SERIAL PRIMARY KEY,
  name       VARCHAR(120) NOT NULL,
  email      VARCHAR(150) NOT NULL,
  rating     SMALLINT     NOT NULL CHECK (rating BETWEEN 1 AND 5),
  message    TEXT         NOT NULL,
  is_visible BOOLEAN      DEFAULT TRUE,
  created_at TIMESTAMP    DEFAULT CURRENT_TIMESTAMP
);


-- TABLE 7: users
CREATE TABLE IF NOT EXISTS users (
  id            SERIAL PRIMARY KEY,
  first_name    VARCHAR(60)  NOT NULL,
  last_name     VARCHAR(60)  NOT NULL,
  email         VARCHAR(150) NOT NULL UNIQUE,
  password_hash VARCHAR(255) NOT NULL,
  phone         VARCHAR(30)  DEFAULT NULL,
  role          VARCHAR(10)  NOT NULL DEFAULT 'customer'
  CHECK (role IN ('admin', 'customer')),
  is_active     BOOLEAN      DEFAULT TRUE,
  last_login    TIMESTAMP    NULL DEFAULT NULL,
  created_at    TIMESTAMP    DEFAULT CURRENT_TIMESTAMP
);
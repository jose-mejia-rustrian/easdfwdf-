-- 2) Create tables
USE video_games_eda;

CREATE TABLE IF NOT EXISTS developers (
  developer_id INT AUTO_INCREMENT PRIMARY KEY,
  developer_name VARCHAR(150) NOT NULL UNIQUE,
  description TEXT NULL,
  created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  is_active BOOL NOT NULL DEFAULT 1,
  CHECK (CHAR_LENGTH(developer_name) > 0),
  CHECK (is_active IN (0,1))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish_ci;

CREATE TABLE IF NOT EXISTS publishers (
  publisher_id INT AUTO_INCREMENT PRIMARY KEY,
  publisher_name VARCHAR(150) NOT NULL UNIQUE,
  description TEXT NULL,
  created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  is_active BOOL NOT NULL DEFAULT 1,
  CHECK (CHAR_LENGTH(publisher_name) > 0),
  CHECK (is_active IN (0,1))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish_ci;

CREATE TABLE IF NOT EXISTS regions (
  region_id INT AUTO_INCREMENT PRIMARY KEY,
  region_name VARCHAR(100) NOT NULL UNIQUE,
  created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  is_active BOOL NOT NULL DEFAULT 1,
  CHECK (CHAR_LENGTH(region_name) > 0),
  CHECK (is_active IN (0,1))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish_ci;

CREATE TABLE IF NOT EXISTS games (
  game_id INT AUTO_INCREMENT PRIMARY KEY,
  title VARCHAR(255) NOT NULL,
  developer_id INT NOT NULL,
  publisher_id INT NOT NULL,
  notes TEXT NULL,
  created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  is_active BOOL NOT NULL DEFAULT 1,
  CHECK (CHAR_LENGTH(title) > 0),
  CHECK (is_active IN (0,1)),
  CONSTRAINT fk_games_developers FOREIGN KEY (developer_id) REFERENCES developers(developer_id) ON UPDATE CASCADE ON DELETE RESTRICT,
  CONSTRAINT fk_games_publishers FOREIGN KEY (publisher_id) REFERENCES publishers(publisher_id) ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish_ci;

CREATE TABLE IF NOT EXISTS game_releases (
  release_id INT AUTO_INCREMENT PRIMARY KEY,
  game_id INT NOT NULL,
  region_id INT NOT NULL,
  release_datetime DATETIME NULL,
  release_status VARCHAR(20) NOT NULL DEFAULT 'Unreleased',
  is_released BOOL NOT NULL DEFAULT 0,
  created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  CHECK (release_status IN ('Released','Unreleased')),
  CHECK (is_released IN (0,1)),
  CONSTRAINT fk_releases_games FOREIGN KEY (game_id) REFERENCES games(game_id) ON UPDATE CASCADE ON DELETE RESTRICT,
  CONSTRAINT fk_releases_regions FOREIGN KEY (region_id) REFERENCES regions(region_id) ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish_ci;

CREATE TABLE IF NOT EXISTS game_sources (
  source_id INT AUTO_INCREMENT PRIMARY KEY,
  game_id INT NOT NULL,
  ref_code VARCHAR(50) NULL,
  source_note TEXT NULL,
  created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  CHECK (ref_code IS NULL OR CHAR_LENGTH(ref_code) > 0),
  CONSTRAINT fk_sources_games FOREIGN KEY (game_id) REFERENCES games(game_id) ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish_ci;

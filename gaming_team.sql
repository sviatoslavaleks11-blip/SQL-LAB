CREATE DATABASE IF NOT EXISTS gaming_team CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE gaming_team;

CREATE TABLE team (
  team_id INT AUTO_INCREMENT PRIMARY KEY,
  team_name VARCHAR(100) NOT NULL,
  foundation_date DATE,
  country VARCHAR(80)
);

CREATE TABLE game (
  game_id INT AUTO_INCREMENT PRIMARY KEY,
  game_name VARCHAR(100) NOT NULL,
  genre VARCHAR(60),
  platform VARCHAR(60)
);

CREATE TABLE player (
  player_id INT AUTO_INCREMENT PRIMARY KEY,
  team_id INT NOT NULL,
  nickname VARCHAR(60) NOT NULL UNIQUE,
  first_name VARCHAR(60),
  last_name VARCHAR(60),
  role VARCHAR(60),
  join_date DATE,
  FOREIGN KEY (team_id) REFERENCES team(team_id)
);

CREATE TABLE training (
  training_id INT AUTO_INCREMENT PRIMARY KEY,
  team_id INT NOT NULL,
  game_id INT NOT NULL,
  training_date DATETIME NOT NULL,
  topic VARCHAR(200),
  duration_minutes INT NOT NULL CHECK (duration_minutes > 0),
  FOREIGN KEY (team_id) REFERENCES team(team_id),
  FOREIGN KEY (game_id) REFERENCES game(game_id)
);

CREATE TABLE `match` (
  match_id INT AUTO_INCREMENT PRIMARY KEY,
  team_id INT NOT NULL,
  game_id INT NOT NULL,
  opponent VARCHAR(100) NOT NULL,
  match_date DATETIME NOT NULL,
  result VARCHAR(20) NOT NULL,
  score VARCHAR(30),
  FOREIGN KEY (team_id) REFERENCES team(team_id),
  FOREIGN KEY (game_id) REFERENCES game(game_id)
);

CREATE TABLE player_match_stats (
  stats_id INT AUTO_INCREMENT PRIMARY KEY,
  player_id INT NOT NULL,
  match_id INT NOT NULL,
  points INT NOT NULL DEFAULT 0 CHECK (points >= 0),
  kills INT NOT NULL DEFAULT 0 CHECK (kills >= 0),
  deaths INT NOT NULL DEFAULT 0 CHECK (deaths >= 0),
  assists INT NOT NULL DEFAULT 0 CHECK (assists >= 0),
  UNIQUE (player_id, match_id),
  FOREIGN KEY (player_id) REFERENCES player(player_id),
  FOREIGN KEY (match_id) REFERENCES `match`(match_id)
);

CREATE DATABASE IF NOT EXISTS practice
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_0900_ai_ci;

USE practice;

CREATE TABLE IF NOT EXISTS users (
  id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(50) NOT NULL,
  email VARCHAR(100) NOT NULL UNIQUE,
  age TINYINT UNSIGNED,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Create
INSERT INTO users (name, email, age) VALUES
  ('小张', 'zhang@example.com', 25),
  ('小李', 'li@example.com', 30);

-- Read
SELECT * FROM users;

-- Update
UPDATE users SET age = 26 WHERE name = '小张';

-- Delete
DELETE FROM users WHERE email = 'li@example.com';
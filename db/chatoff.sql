-- Step 1: Create and select the database
CREATE DATABASE IF NOT EXISTS chatoff;
USE chatoff;

-- -----------------------------------------------------
-- Step 2: Create the `users` table
-- This table stores all user account information.
-- -----------------------------------------------------
CREATE TABLE users (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(100) NOT NULL,
  username VARCHAR(50) NOT NULL UNIQUE,
  email VARCHAR(100) NOT NULL UNIQUE,
  password_hash VARCHAR(255) NOT NULL,
  profile_picture_url VARCHAR(255) DEFAULT NULL,
  status ENUM('online', 'offline') NOT NULL DEFAULT 'offline',
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- -----------------------------------------------------
-- Step 3: Create the `contacts` table
-- This manages chat requests and connections between users.
-- -----------------------------------------------------
CREATE TABLE contacts (
  id INT AUTO_INCREMENT PRIMARY KEY,
  requester_id INT NOT NULL,
  addressee_id INT NOT NULL,
  status ENUM('pending', 'accepted', 'blocked') NOT NULL DEFAULT 'pending',
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (requester_id) REFERENCES users(id) ON DELETE CASCADE,
  FOREIGN KEY (addressee_id) REFERENCES users(id) ON DELETE CASCADE,
  UNIQUE (requester_id, addressee_id)
);

-- -----------------------------------------------------
-- Step 4: Create the `chats` table
-- This table represents a conversation thread.
-- A chat can be a direct message (one-on-one) or a group.
-- -----------------------------------------------------
CREATE TABLE chats (
  id INT AUTO_INCREMENT PRIMARY KEY,
  type ENUM('direct', 'group') NOT NULL DEFAULT 'direct',
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- -----------------------------------------------------
-- Step 5: Create the `chat_participants` table
-- This table links users to their chat threads (many-to-many relationship).
-- -----------------------------------------------------
CREATE TABLE chat_participants (
  chat_id INT NOT NULL,
  user_id INT NOT NULL,
  PRIMARY KEY (chat_id, user_id),
  FOREIGN KEY (chat_id) REFERENCES chats(id) ON DELETE CASCADE,
  FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
);

-- -----------------------------------------------------
-- Step 6: Create the `messages` table
-- This table stores every message sent in any chat.
-- -----------------------------------------------------
CREATE TABLE messages (
  id INT AUTO_INCREMENT PRIMARY KEY,
  chat_id INT NOT NULL,
  sender_id INT NOT NULL,
  content TEXT NOT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (chat_id) REFERENCES chats(id) ON DELETE CASCADE,
  FOREIGN KEY (sender_id) REFERENCES users(id) ON DELETE CASCADE
);
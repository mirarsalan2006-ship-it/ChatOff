-- Chat Messenger Database Setup Script
-- This script creates the database and tables required for the Chat Messenger application

-- Create database if it doesn't exist
CREATE DATABASE IF NOT EXISTS chat_application;
USE chat_application;

-- Drop existing tables if they exist (for clean setup)
DROP TABLE IF EXISTS `user_account`;
DROP TABLE IF EXISTS `files`;
DROP TABLE IF EXISTS `user`;

-- Create user table
CREATE TABLE `user` (
  `UserID` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `UserName` varchar(255) NOT NULL,
  `Password` varchar(255) NOT NULL,
  PRIMARY KEY (`UserID`),
  UNIQUE KEY `UserName` (`UserName`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- Create user_account table
CREATE TABLE `user_account` (
  `UserID` int(10) unsigned NOT NULL,
  `UserName` varchar(255) DEFAULT NULL,
  `Gender` char(1) NOT NULL DEFAULT '',
  `Image` longblob,
  `ImageString` varchar(255) DEFAULT '',
  `Status` char(1) NOT NULL DEFAULT '1',
  PRIMARY KEY (`UserID`),
  CONSTRAINT `user_account_ibfk_1` FOREIGN KEY (`UserID`) REFERENCES `user` (`UserID`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- Create files table
CREATE TABLE `files` (
  `FileID` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `FileExtension` varchar(255) DEFAULT NULL,
  `BlurHash` varchar(255) DEFAULT NULL,
  `Status` char(1) NOT NULL DEFAULT '0',
  PRIMARY KEY (`FileID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- Insert sample users for testing
INSERT INTO `user` (`UserName`, `Password`) VALUES 
('admin', '123'),
('testuser', '123'),
('user1', '123');

INSERT INTO `user_account` (`UserID`, `UserName`, `Gender`, `ImageString`, `Status`) VALUES 
(1, 'admin', '', '', '1'),
(2, 'testuser', '', '', '1'),
(3, 'user1', '', '', '1');

-- Display success message
SELECT 'Database setup completed successfully!' as Status;


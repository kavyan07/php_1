-- PHP MVC Application v-1.0.0
-- Database: sample
-- Run this SQL in phpMyAdmin or MySQL CLI

CREATE DATABASE IF NOT EXISTS `sample`;
USE `sample`;

-- 1. Products Table
CREATE TABLE IF NOT EXISTS `products` (
    `product_id` INT AUTO_INCREMENT PRIMARY KEY,
    `name` VARCHAR(255) NOT NULL,
    `sku` VARCHAR(100) DEFAULT NULL,
    `price` DECIMAL(10,2) DEFAULT 0.00,
    `status` TINYINT(1) DEFAULT 1
) ENGINE=InnoDB;

-- 2. Categories Table
CREATE TABLE IF NOT EXISTS `categories` (
    `category_id` INT AUTO_INCREMENT PRIMARY KEY,
    `name` VARCHAR(255) NOT NULL,
    `status` TINYINT(1) DEFAULT 1
) ENGINE=InnoDB;

-- 3. Customers Table
CREATE TABLE IF NOT EXISTS `customers` (
    `customer_id` INT AUTO_INCREMENT PRIMARY KEY,
    `name` VARCHAR(255) NOT NULL,
    `email` VARCHAR(255) DEFAULT NULL,
    `phone` VARCHAR(20) DEFAULT NULL,
    `status` TINYINT(1) DEFAULT 1
) ENGINE=InnoDB;

-- 4. Customer Groups Table
CREATE TABLE IF NOT EXISTS `customer_groups` (
    `customer_group_id` INT AUTO_INCREMENT PRIMARY KEY,
    `name` VARCHAR(255) NOT NULL,
    `status` TINYINT(1) DEFAULT 1
) ENGINE=InnoDB;

-- 5. Product Media Table
CREATE TABLE IF NOT EXISTS `product_media` (
    `media_id` INT AUTO_INCREMENT PRIMARY KEY,
    `product_id` INT DEFAULT NULL,
    `media_url` VARCHAR(500) DEFAULT NULL,
    `status` TINYINT(1) DEFAULT 1
) ENGINE=InnoDB;

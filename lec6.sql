-- ===== MySQL: databases =====
SHOW DATABASES;
CREATE DATABASE `mbta`;
USE mbta;

-- ===== MySQL: tables =====
CREATE TABLE `cards` (
    `id` INT AUTO_INCREMENT,
    PRIMARY KEY(`id`)
);
SHOW TABLES;
DESCRIBE cards;

CREATE TABLE `stations` (
    `id` INT AUTO_INCREMENT,
    `name` VARCHAR(32) NOT NULL UNIQUE,
    `line` ENUM('blue', 'green', 'orange', 'red') NOT NULL,
    PRIMARY KEY(`id`)
);
DESCRIBE stations;

-- swipes: id and datetime are from the lecture; the other columns are reconstructed
CREATE TABLE `swipes` (
    `id` INT AUTO_INCREMENT,
    `card_id` INT,
    `station_id` INT,
    `type` ENUM('enter', 'exit', 'deposit') NOT NULL,
    `datetime` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `amount` DECIMAL(5,2) NOT NULL CHECK(`amount` != 0),
    PRIMARY KEY(`id`),
    FOREIGN KEY(`station_id`) REFERENCES `stations`(`id`),
    FOREIGN KEY(`card_id`) REFERENCES `cards`(`id`)
);

-- ===== MySQL: alter table =====
ALTER TABLE `stations` MODIFY `line` ENUM('blue', 'green', 'orange', 'red', 'silver') NOT NULL;   -- exact list reconstructed
ALTER TABLE `collections` ADD COLUMN `deleted` TINYINT DEFAULT 0;

-- ===== MySQL: stored procedure =====
DELIMITER //
CREATE PROCEDURE `current_collection`()
BEGIN
    SELECT `title`, `accession_number`, `acquired`
    FROM `collections` WHERE `deleted` = 0;
END//
DELIMITER ;

CALL current_collection();
UPDATE `collections` SET `deleted` = 1 WHERE `title` = 'Farmers Working at Dawn';
CALL current_collection();

-- ===== MySQL: procedure with input (sell) =====
CREATE TABLE `transactions` ( ... );   -- columns reconstructed
DELIMITER //
CREATE PROCEDURE `sell`(IN `sold_id` INT)
BEGIN
    UPDATE `collections` SET `deleted` = 1 WHERE `id` = `sold_id`;
    INSERT INTO `transactions` (`title`, `action`)
    SELECT `title`, 'sold' FROM `collections` WHERE `id` = `sold_id`;
END//
DELIMITER ;
CALL sell(2);   -- example ID

-- ===== PostgreSQL =====
psql ...                          -- shell login
\l                                -- list databases
CREATE DATABASE "mbta";
\c mbta                           -- connect (MySQL's USE)
\dt                               -- list tables
CREATE TABLE "cards" (
    "id" SERIAL,
    PRIMARY KEY("id")
);
CREATE TYPE "swipe_type" AS ENUM ('enter', 'exit', 'deposit');
CREATE TABLE "swipes" (
    "id" SERIAL,
    "type" swipe_type NOT NULL,
    "datetime" TIMESTAMP NOT NULL DEFAULT now(),   -- default form reconstructed
    "amount" NUMERIC(5,2) NOT NULL,
    PRIMARY KEY("id")
);

-- ===== Access control (MySQL) =====
CREATE USER 'carter' IDENTIFIED BY 'password';   -- the lecture warns not to use this password
SHOW DATABASES;                                   -- carter cannot see rideshare yet
GRANT SELECT ON `rideshare`.`analysis` TO 'carter';
GRANT SELECT, INSERT ON ... TO 'carter';          -- multiple privileges, table list reconstructed
GRANT ALL ON *.* TO 'carter';
REVOKE SELECT ON `rideshare`.`analysis` FROM 'carter';

-- ===== Prepared statement (MySQL) =====
PREPARE `balance_check`
FROM 'SELECT `balance` FROM `accounts` WHERE `id` = ?';
SET @id = 1;
EXECUTE `balance_check` USING @id;

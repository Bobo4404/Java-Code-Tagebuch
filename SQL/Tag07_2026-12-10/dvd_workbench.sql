-- DVD-Sammlung für MySQL Workbench
-- Import ins Modell: File > Import > Reverse Engineer MySQL Create Script...

CREATE SCHEMA IF NOT EXISTS `DVD` DEFAULT CHARACTER SET utf8mb4;
USE `DVD`;

CREATE TABLE `Land` (
  `Land_id` INT NOT NULL AUTO_INCREMENT,
  `land` VARCHAR(45) NOT NULL,
  PRIMARY KEY (`Land_id`)
) ENGINE = InnoDB;

CREATE TABLE `Regisseur` (
  `Regisseur_id` INT NOT NULL AUTO_INCREMENT,
  `vorname` VARCHAR(45) NULL,
  `nachname` VARCHAR(45) NOT NULL,
  PRIMARY KEY (`Regisseur_id`)
) ENGINE = InnoDB;

CREATE TABLE `Schauspieler` (
  `Schauspieler_id` INT NOT NULL AUTO_INCREMENT,
  `vorname` VARCHAR(45) NULL,
  `nachname` VARCHAR(45) NOT NULL,
  PRIMARY KEY (`Schauspieler_id`)
) ENGINE = InnoDB;

CREATE TABLE `Regal` (
  `Regal_id` INT NOT NULL AUTO_INCREMENT,
  `ort` VARCHAR(45) NOT NULL,
  PRIMARY KEY (`Regal_id`)
) ENGINE = InnoDB;

CREATE TABLE `Film` (
  `Film_id` INT NOT NULL AUTO_INCREMENT,
  `titel` VARCHAR(100) NOT NULL,
  `jahr` YEAR NULL,
  `Regisseur_id` INT NOT NULL,
  `Land_id` INT NOT NULL,
  PRIMARY KEY (`Film_id`),
  INDEX `fk_Film_Regisseur_idx` (`Regisseur_id`),
  INDEX `fk_Film_Land_idx` (`Land_id`),
  CONSTRAINT `fk_Film_Regisseur` FOREIGN KEY (`Regisseur_id`) REFERENCES `Regisseur` (`Regisseur_id`),
  CONSTRAINT `fk_Film_Land` FOREIGN KEY (`Land_id`) REFERENCES `Land` (`Land_id`)
) ENGINE = InnoDB;

-- m:n Film <-> Schauspieler
CREATE TABLE `Film_has_Schauspieler` (
  `Film_id` INT NOT NULL,
  `Schauspieler_id` INT NOT NULL,
  PRIMARY KEY (`Film_id`, `Schauspieler_id`),
  INDEX `fk_FhS_Schauspieler_idx` (`Schauspieler_id`),
  CONSTRAINT `fk_FhS_Film` FOREIGN KEY (`Film_id`) REFERENCES `Film` (`Film_id`),
  CONSTRAINT `fk_FhS_Schauspieler` FOREIGN KEY (`Schauspieler_id`) REFERENCES `Schauspieler` (`Schauspieler_id`)
) ENGINE = InnoDB;

-- 1:n Schauspieler -> Zusatztext
CREATE TABLE `Zusatztext` (
  `Zusatztext_id` INT NOT NULL AUTO_INCREMENT,
  `zusatztext` VARCHAR(255) NOT NULL,
  `Schauspieler_id` INT NOT NULL,
  PRIMARY KEY (`Zusatztext_id`),
  INDEX `fk_Zusatztext_Schauspieler_idx` (`Schauspieler_id`),
  CONSTRAINT `fk_Zusatztext_Schauspieler` FOREIGN KEY (`Schauspieler_id`) REFERENCES `Schauspieler` (`Schauspieler_id`)
) ENGINE = InnoDB;

-- DVD: eigene Nummer, ein Film, ein Regal; Kopie verweist auf ihr Original (NULL = Original)
CREATE TABLE `DVD` (
  `DVD_id` INT NOT NULL,
  `Film_id` INT NOT NULL,
  `Regal_id` INT NOT NULL,
  `Original_DVD_id` INT NULL,
  PRIMARY KEY (`DVD_id`),
  INDEX `fk_DVD_Film_idx` (`Film_id`),
  INDEX `fk_DVD_Regal_idx` (`Regal_id`),
  INDEX `fk_DVD_Original_idx` (`Original_DVD_id`),
  CONSTRAINT `fk_DVD_Film` FOREIGN KEY (`Film_id`) REFERENCES `Film` (`Film_id`),
  CONSTRAINT `fk_DVD_Regal` FOREIGN KEY (`Regal_id`) REFERENCES `Regal` (`Regal_id`),
  CONSTRAINT `fk_DVD_Original` FOREIGN KEY (`Original_DVD_id`) REFERENCES `DVD` (`DVD_id`)
) ENGINE = InnoDB;

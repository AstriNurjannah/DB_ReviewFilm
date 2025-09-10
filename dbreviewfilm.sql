-- MySQL Workbench Forward Engineering

SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0;
SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0;
SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION';

-- -----------------------------------------------------
-- Schema db_reviewfilm
-- -----------------------------------------------------

-- -----------------------------------------------------
-- Schema db_reviewfilm
-- -----------------------------------------------------
CREATE SCHEMA IF NOT EXISTS `db_reviewfilm` DEFAULT CHARACTER SET utf8 ;
USE `db_reviewfilm` ;

-- -----------------------------------------------------
-- Table `db_reviewfilm`.`user`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `db_reviewfilm`.`user` (
  `iduser` INT NOT NULL,
  `username` VARCHAR(45) NOT NULL,
  `email` VARCHAR(45) NOT NULL,
  `password` VARCHAR(45) NOT NULL,
  PRIMARY KEY (`iduser`))
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `db_reviewfilm`.`profil`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `db_reviewfilm`.`profil` (
  `idprofil` INT NOT NULL,
  `age` INT NOT NULL,
  `biodata` TEXT NOT NULL,
  `user_iduser` INT NOT NULL,
  PRIMARY KEY (`idprofil`),
  INDEX `fk_profil_user_idx` (`user_iduser` ASC) VISIBLE,
  CONSTRAINT `fk_profil_user`
    FOREIGN KEY (`user_iduser`)
    REFERENCES `db_reviewfilm`.`user` (`iduser`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `db_reviewfilm`.`genre`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `db_reviewfilm`.`genre` (
  `idgenre` INT NOT NULL,
  `name` VARCHAR(45) NOT NULL,
  PRIMARY KEY (`idgenre`))
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `db_reviewfilm`.`movie`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `db_reviewfilm`.`movie` (
  `idmovie` INT NOT NULL,
  `title` VARCHAR(45) NOT NULL,
  `poster` VARCHAR(45) NOT NULL,
  `summary` VARCHAR(45) NOT NULL,
  `year` INT NOT NULL,
  `genre_idgenre` INT NOT NULL,
  PRIMARY KEY (`idmovie`),
  INDEX `fk_movie_genre1_idx` (`genre_idgenre` ASC) VISIBLE,
  CONSTRAINT `fk_movie_genre1`
    FOREIGN KEY (`genre_idgenre`)
    REFERENCES `db_reviewfilm`.`genre` (`idgenre`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `db_reviewfilm`.`review`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `db_reviewfilm`.`review` (
  `idreview` INT NOT NULL,
  `rating` VARCHAR(45) NOT NULL,
  `critics` VARCHAR(45) NOT NULL,
  `user_iduser` INT NOT NULL,
  `movie_idmovie` INT NOT NULL,
  PRIMARY KEY (`idreview`),
  INDEX `fk_review_user1_idx` (`user_iduser` ASC) VISIBLE,
  INDEX `fk_review_movie1_idx` (`movie_idmovie` ASC) VISIBLE,
  CONSTRAINT `fk_review_user1`
    FOREIGN KEY (`user_iduser`)
    REFERENCES `db_reviewfilm`.`user` (`iduser`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_review_movie1`
    FOREIGN KEY (`movie_idmovie`)
    REFERENCES `db_reviewfilm`.`movie` (`idmovie`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `db_reviewfilm`.`cast`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `db_reviewfilm`.`cast` (
  `idcast` INT NOT NULL,
  `age` INT NOT NULL,
  `biodata` VARCHAR(45) NOT NULL,
  PRIMARY KEY (`idcast`))
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `db_reviewfilm`.`role`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `db_reviewfilm`.`role` (
  `idrole` INT NOT NULL,
  `name` VARCHAR(45) NOT NULL,
  PRIMARY KEY (`idrole`))
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `db_reviewfilm`.`berperan`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `db_reviewfilm`.`berperan` (
  `` INT NOT NULL,
  PRIMARY KEY (``))
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `db_reviewfilm`.`movie_has_role`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `db_reviewfilm`.`movie_has_role` (
  `movie_idmovie` INT NOT NULL,
  `role_idrole` INT NOT NULL,
  `cast_idcast` INT NOT NULL,
  PRIMARY KEY (`movie_idmovie`, `role_idrole`, `cast_idcast`),
  INDEX `fk_movie_has_role_role1_idx` (`role_idrole` ASC) VISIBLE,
  INDEX `fk_movie_has_role_movie1_idx` (`movie_idmovie` ASC) VISIBLE,
  INDEX `fk_movie_has_role_cast1_idx` (`cast_idcast` ASC) VISIBLE,
  CONSTRAINT `fk_movie_has_role_movie1`
    FOREIGN KEY (`movie_idmovie`)
    REFERENCES `db_reviewfilm`.`movie` (`idmovie`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_movie_has_role_role1`
    FOREIGN KEY (`role_idrole`)
    REFERENCES `db_reviewfilm`.`role` (`idrole`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_movie_has_role_cast1`
    FOREIGN KEY (`cast_idcast`)
    REFERENCES `db_reviewfilm`.`cast` (`idcast`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


SET SQL_MODE=@OLD_SQL_MODE;
SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS;
SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS;

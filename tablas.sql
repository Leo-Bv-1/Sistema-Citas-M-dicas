-- SQL script for creating the requested tables

-- Table 1: A comprehensive table for Persona, Usuario, and Administrador
-- This table includes all fields from Persona and Usuario, with a 'rol' column to distinguish between different types.
CREATE TABLE IF NOT EXISTS `personas_usuarios_administradores` (
  `id` INT AUTO_INCREMENT PRIMARY KEY,
  `nombre` VARCHAR(255) NOT NULL,
  `apellido` VARCHAR(255) NOT NULL,
  `dni` VARCHAR(20) NOT NULL UNIQUE,
  `telefono` VARCHAR(20),
  `direccion` VARCHAR(255),
  `nombreUsuario` VARCHAR(255) UNIQUE,
  `contrasenia` VARCHAR(255),
  `estado` BOOLEAN,
  `rol` ENUM('Persona', 'Usuario', 'Administrador') NOT NULL,
  `usuarioCreacion` VARCHAR(255),
  `fechaCreacion` TIMESTAMP,
  `usuarioModificacion` VARCHAR(255),
  `fechaModificacion` TIMESTAMP
);

-- Table 2: A table exclusively for Administrador
-- This table is designed to hold only administrator records, inheriting all user-related fields.
CREATE TABLE IF NOT EXISTS `administradores` (
  `id` INT AUTO_INCREMENT PRIMARY KEY,
  `nombre` VARCHAR(255) NOT NULL,
  `apellido` VARCHAR(255) NOT NULL,
  `dni` VARCHAR(20) NOT NULL UNIQUE,
  `telefono` VARCHAR(20),
  `direccion` VARCHAR(255),
  `nombreUsuario` VARCHAR(255) UNIQUE,
  `contrasenia` VARCHAR(255),
  `estado` BOOLEAN,
  `usuarioCreacion` VARCHAR(255),
  `fechaCreacion` TIMESTAMP,
  `usuarioModificacion` VARCHAR(255),
  `fechaModificacion` TIMESTAMP
);

-- Table 3: A table for Administrador and Persona
-- This table contains fields common to both Administrador and Persona, using a 'rol' to differentiate.
CREATE TABLE IF NOT EXISTS `administradores_y_personas` (
  `id` INT AUTO_INCREMENT PRIMARY KEY,
  `nombre` VARCHAR(255) NOT NULL,
  `apellido` VARCHAR(255) NOT NULL,
  `dni` VARCHAR(20) NOT NULL UNIQUE,
  `telefono` VARCHAR(20),
  `direccion` VARCHAR(255),
  `rol` ENUM('Persona', 'Administrador') NOT NULL,
  `usuarioCreacion` VARCHAR(255),
  `fechaCreacion` TIMESTAMP,
  `usuarioModificacion` VARCHAR(255),
  `fechaModificacion` TIMESTAMP
);

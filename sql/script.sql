CREATE DATABASE IF NOT EXISTS mvc_pdo CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE mvc_pdo;

DROP TABLE IF EXISTS matriculas;
DROP TABLE IF EXISTS cursos;
DROP TABLE IF EXISTS alumnos;

CREATE TABLE alumnos (
  id INT AUTO_INCREMENT PRIMARY KEY,
  nombre VARCHAR(100) NOT NULL,
  email VARCHAR(120) NOT NULL UNIQUE
);

CREATE TABLE cursos (
  id INT AUTO_INCREMENT PRIMARY KEY,
  nombre VARCHAR(120) NOT NULL,
  nivel VARCHAR(30) NOT NULL
);

CREATE TABLE matriculas (
  id INT AUTO_INCREMENT PRIMARY KEY,
  alumno_id INT NOT NULL,
  curso_id INT NOT NULL,
  fecha DATE NOT NULL,

  UNIQUE KEY uq_alumno_curso (alumno_id, curso_id),

  CONSTRAINT fk_matriculas_alumnos
    FOREIGN KEY (alumno_id) REFERENCES alumnos(id)
    ON UPDATE CASCADE
    ON DELETE CASCADE,

  CONSTRAINT fk_matriculas_cursos
    FOREIGN KEY (curso_id) REFERENCES cursos(id)
    ON UPDATE CASCADE
    ON DELETE CASCADE
);

INSERT INTO alumnos (nombre, email) VALUES
('Ana López', 'ana@demo.com'),
('Carlos Ruiz', 'carlos@demo.com');

INSERT INTO cursos (nombre, nivel) VALUES
('Programación 1', 'básico'),
('Bases de datos', 'intermedio');

INSERT INTO matriculas (alumno_id, curso_id, fecha) VALUES
(1, 1, '2026-03-01');
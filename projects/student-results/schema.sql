CREATE DATABASE IF NOT EXISTS student_results;
USE student_results;

CREATE TABLE IF NOT EXISTS students (
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(120) NOT NULL,
    email VARCHAR(160) NOT NULL UNIQUE
);

CREATE TABLE IF NOT EXISTS subjects (
    subject_id INT PRIMARY KEY AUTO_INCREMENT,
    subject_code VARCHAR(12) NOT NULL UNIQUE,
    subject_name VARCHAR(100) NOT NULL
);

CREATE TABLE IF NOT EXISTS exam_results (
    result_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT NOT NULL,
    subject_id INT NOT NULL,
    exam_year SMALLINT NOT NULL,
    mark DECIMAL(5,2) NOT NULL,
    CONSTRAINT chk_mark_range CHECK (mark >= 0 AND mark <= 100),
    CONSTRAINT uq_student_subject_year UNIQUE (student_id, subject_id, exam_year),
    CONSTRAINT fk_result_student FOREIGN KEY (student_id) REFERENCES students(student_id),
    CONSTRAINT fk_result_subject FOREIGN KEY (subject_id) REFERENCES subjects(subject_id)
);

INSERT INTO students (full_name, email) VALUES
    ('Amara Silva', 'amara@example.test'),
    ('Nimal Perera', 'nimal@example.test'),
    ('Kavindi Fernando', 'kavindi@example.test');

INSERT INTO subjects (subject_code, subject_name) VALUES
    ('ICT101', 'Information Technology'),
    ('DB101', 'Database Fundamentals'),
    ('WEB101', 'Web Development');

INSERT INTO exam_results (student_id, subject_id, exam_year, mark) VALUES
    (1, 1, 2026, 78), (1, 2, 2026, 84), (1, 3, 2026, 73),
    (2, 1, 2026, 61), (2, 2, 2026, 55), (2, 3, 2026, 68),
    (3, 1, 2026, 91), (3, 2, 2026, 87), (3, 3, 2026, 95);

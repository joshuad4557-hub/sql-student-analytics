PRAGMA foreign_keys = ON;

DROP TABLE IF EXISTS assessments;
DROP TABLE IF EXISTS enrollments;
DROP TABLE IF EXISTS courses;
DROP TABLE IF EXISTS students;

CREATE TABLE students (
    student_id INTEGER PRIMARY KEY,
    name TEXT NOT NULL,
    email TEXT NOT NULL UNIQUE
);

CREATE TABLE courses (
    course_id INTEGER PRIMARY KEY,
    course_name TEXT NOT NULL,
    credits INTEGER NOT NULL CHECK (credits > 0)
);

CREATE TABLE enrollments (
    enrollment_id INTEGER PRIMARY KEY,
    student_id INTEGER NOT NULL,
    course_id INTEGER NOT NULL,
    enrolled_on TEXT NOT NULL,
    UNIQUE(student_id, course_id),
    FOREIGN KEY (student_id) REFERENCES students(student_id),
    FOREIGN KEY (course_id) REFERENCES courses(course_id)
);

CREATE TABLE assessments (
    assessment_id INTEGER PRIMARY KEY,
    enrollment_id INTEGER NOT NULL,
    assessment_name TEXT NOT NULL,
    score REAL NOT NULL CHECK (score BETWEEN 0 AND 100),
    FOREIGN KEY (enrollment_id) REFERENCES enrollments(enrollment_id)
);

INSERT INTO students VALUES
(1, 'Ada Lovelace', 'ada@example.com'),
(2, 'Alan Turing', 'alan@example.com'),
(3, 'Grace Hopper', 'grace@example.com'),
(4, 'Katherine Johnson', 'katherine@example.com');

INSERT INTO courses VALUES
(1, 'Data Structures', 3),
(2, 'Database Systems', 3),
(3, 'Web Development', 3);

INSERT INTO enrollments VALUES
(1, 1, 1, '2026-01-10'),
(2, 1, 2, '2026-01-10'),
(3, 2, 1, '2026-01-11'),
(4, 2, 3, '2026-01-11'),
(5, 3, 2, '2026-01-12'),
(6, 4, 3, '2026-01-12');

INSERT INTO assessments VALUES
(1, 1, 'Midterm', 92),
(2, 1, 'Final', 95),
(3, 2, 'Midterm', 88),
(4, 2, 'Final', 91),
(5, 3, 'Midterm', 84),
(6, 3, 'Final', 89),
(7, 4, 'Project', 93),
(8, 5, 'Final', 96),
(9, 6, 'Project', 90);

CREATE DATABASE universitydb;

CREATE SCHEMA university;

CREATE TABLE university.students(
    student_id SERIAL  PRIMARY KEY ,
    first_name VARCHAR(50) NOT NULL ,
    last_name VARCHAR(50) NOT NULL ,
    birth_date DATE CHECK ( EXTRACT(YEAR FROM AGE(CURRENT_DATE,birth_date)) >=18),
    email VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE university.courses(
    course_id SERIAL PRIMARY KEY ,
    course_name VARCHAR(100) NOT NULL ,
    credits INT
);

CREATE TABLE enrollments(
    enrollment_id SERIAL PRIMARY KEY ,
    student_id INT,
    FOREIGN KEY (student_id) REFERENCES university.students(student_id),
    course_id INT       ,
    FOREIGN KEY (course_id) REFERENCES university.courses(course_id),
    enroll_date DATE
);

DROP TABLE enrollments;

DROP TABLE university.courses;

DROP TABLE university.students;


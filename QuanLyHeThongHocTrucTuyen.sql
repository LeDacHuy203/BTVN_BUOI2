-- Khoi tao database
CREATE DATABASE ElearningDB;

-- Khoi tao schema
CREATE SCHEMA elearning;

-- Khoi tao bang Students
CREATE TABLE elearning.students(
    student_id SERIAL PRIMARY KEY ,
    first_name VARCHAR(50) NOT NULL ,
    last_name VARCHAR(50) NOT NULL ,
    email TEXT UNIQUE NOT NULL
);

-- Khoi tao Instructors
CREATE TABLE elearning.instructors(
    instructor_id SERIAL PRIMARY KEY ,
    first_name VARCHAR(50) NOT NULL ,
    last_name VARCHAR(50) NOT NULL ,
    email TEXT UNIQUE NOT NULL
);

-- Khoi tao bang Courses
CREATE  TABLE elearning.courses(
    course_id SERIAL PRIMARY KEY ,
    course_name VARCHAR(100) NOT NULL ,
    instructor_id INT,
    FOREIGN KEY (instructor_id) REFERENCES elearning.instructors(instructor_id)
);

-- Khoi tao bang Enrollments
CREATE TABLE elearning.enrollments(
    enrollment_id SERIAL PRIMARY KEY ,
    student_id INT,
    course_id INT,
    enroll_date DATE NOT NULL ,
    FOREIGN KEY (student_id) REFERENCES elearning.students(student_id),
    FOREIGN KEY (course_id) REFERENCES elearning.courses(course_id)
);

-- Khoi tao bang Assignments
CREATE TABLE elearning.assignments(
    assignment_id SERIAL PRIMARY KEY ,
    course_id INT,
    FOREIGN KEY (course_id) REFERENCES elearning.courses(course_id),
    title VARCHAR(100) NOT NULL ,
    due_date DATE NOT NULL
);

-- Khoi tao bang submissions
CREATE TABLE elearning.submissions(
    submission_id SERIAL PRIMARY KEY ,
    assignment_id INT,
    FOREIGN KEY (assignment_id) REFERENCES elearning.assignments(assignment_id),
    student_id INT,
    FOREIGN KEY (student_id) REFERENCES elearning.students(student_id),
    submission_date DATE NOT NULL ,
    grade INT CHECK ( grade BETWEEN 0 AND 100)

);

--
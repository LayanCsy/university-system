CREATE TABLE students (
    id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    age INT NOT NULL,
    major VARCHAR(50),
    status ENUM('active','inactive') DEFAULT 'active',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE enrollments (
    id INT NOT NILL AUTO_INCTEMENT PRIMARY KEY NOT NULL,
    semester VARCHAR (8) NOT NULL,
    grade VARCHAR (5) DEFAULT NULL,
    student_id INT NOT NULL,
    course_id INT NOT NULL,

    CONSTRAINT fk_enrolled_student FOREIGN KEY (student_id)  REFERENCES students(id)

     CONSTRAINT fk_enroll_courseFOREIGN KEY (course_id) REFERENCES courses(id)
);

CREATE TABLE courses (
    id INT AUTO_ONCTEMENT PRIMARY KEY NOT NULL,
    code VARCHAR (9) UNIQUE NOT NULL,
    title VARCHAR (50) NOT NULL,
    credits INT NOT NULL,
    department VARCHAR(50) NOT NULL,
    capacity INT NOT NULL DEFAULT 40,
    is_available  TINYINT(0) NOT NULL DEFAULT 0,

    CONSTRAINT
     FOREIGN KEY instructor_id
     REFERENCES instructors(id)
);

CREATE TABLE instructors (
    id INT AUTO_ONCTEMENT PRIMARY KEY NOT NULL,
    name VARCHAR (100) NOT NULL,
    email VARCHAT (100) UNIQUE NOT NULL,
    hire_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    department VARCHAR(50) NOT NULL
);

CREATE TABLE prerequisites (    
    code VARCHAR(9),
    prereq_code VARCHAR(9),

    CONSTRAINT fk_prereq_course
     FOREIGN KEY (code)
     REFERENCES course(code),

    CONSTRAINT fk_prereq_required
     FOREIGN KEY (prereq_code)
     REFERENCES course(code),

    PRIMARY KEY (code, prereq_code) NOT NULL
);

CREATE TABLE waitlist (
    id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT NOT NULL,
    course_id INT NOT NULL,
    position INT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (student_id) REFERENCES students(id),
    FOREIGN KEY (course_id) REFERENCES courses(id)
);


--sample data

INSERT INTO students (name, email, age, major, status)
VALUES 
('Layan Alaboudi', 'tu4454418@taibahu.edu.sa', '22', 'cyber security', 'active'),
('Leen Aloufi', 'tu4451074@taibahu.edu.sa', '21', 'cyber security', 'active'),
('Lina Aloufi', 'tu4451368@taibahu.edu.sa', '21', 'cyber security', 'active'),
('Mayar Alahmadi', 'tu4454828@taibahu.edu.sa', '21', 'cyber security', 'active'),
('Mayasah Khoj', 'tu4454577@taibahu.edu.sa', '21', 'cyber security', 'active');

INSERT INTO instructors (came, email, department, hire_date)
VALUES
('Dr.Reem Musallam Dakilallah Almarwani', 'rmarwani@taibahu.edu.sa', 'cyber security', '2019'),
('Dr.Modhi Mohammed Nasser AlSobeihy', 'msbayhey@taibahu.edu.sa', 'cyber security' , '2016'),
('Dr.Reem Saleh Yousef Kateb', 'rkatb@taibahu.edu.sa', 'cyber security', '2017'),
('Dr.Faiza Al-Omari', 'falomari@taibahu.edu.sa', 'statistics', '2015');

INSERT INTO courses2 (code, title, credits, department, capacity)
VALUES
('CYB325', 'web application debalopment', '4', 'cyber security', '30', 1),
('CYB333', 'cyber threats', '3', 'cyber security', '40', 3),
('CYB345', 'oprating systems', '3', 'cyber security', '30', 2),
('STAT301', 'Probability and Statistics for engineers', '3', 'statistics', '40', 4),
('CYB372', 'DATABASE SYSTEMS', '4', 'cyber security', '30', 1),
('CYB281', 'CYBERSECURITY FUNDAMENTALS', '3', 'cyber security', '40', 3),
('CS112', 'PROGRAMMING II', '4', 'cyber security', '30', 2),
('MATH204', 'CALCULUS II', '3', 'statistics', '40', 4);;

INSERT INTO prerequisites (code, prereq_code)
VALUES
('CYB325', 'CYB372'),
('CYB333', 'CYB281'),
('CYB345', 'CS112'),
('STAT301', 'MATH204');

INSERT INTO enrollments (student_id, course_id, semester, grade)
VALUES
(1,1, 'fall 2025', null),
(2,2,'fall 2025', null),
(3,3,'fall 2025', null);

--index
CREATE INDEX student_enrollments ON enrollments(student_id);
CREATE INDEX course_enrollments ON enrollments(course_id);
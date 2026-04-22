CREATE DATABASE course_manager;
USE course_manager;

CREATE TABLE Course(
	id_course INT PRIMARY KEY,
    title VARCHAR(100),
    price DECIMAL(10,2)
);


INSERT INTO Course (id_course, title, price) VALUES 
(1,'SQL cho người mới bắt đầu', 500000),
(2,'Data Analysis với Python', 1200000),
(3,'Web Design căn bản', 800000);


SELECT title, price, price - (SELECT AVG(price) FROM Course) AS Price_Difference FROM Course;
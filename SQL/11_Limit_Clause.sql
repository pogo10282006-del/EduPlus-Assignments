-- Assignment 11: LIMIT Clause and Pagination

-- Q1
CREATE DATABASE IF NOT EXISTS moviedb;
USE moviedb;

CREATE TABLE movies (
    movie_id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(150) NOT NULL,
    genre VARCHAR(60),
    director VARCHAR(100),
    release_year INT,
    language VARCHAR(50),
    rating DECIMAL(4,1),
    box_office_crore DECIMAL(10,2),
    duration_minutes INT
);

-- Q2
INSERT INTO movies
(title, genre, director, release_year, language,
rating, box_office_crore, duration_minutes)
VALUES
('Dangal','Drama','Nitesh Tiwari',2016,'Hindi',8.4,2024,161),
('Baahubali','Action','SS Rajamouli',2015,'Telugu',8.1,650,158),
('3 Idiots','Comedy','Rajkumar Hirani',2009,'Hindi',8.4,460,170),
('PK','Comedy','Rajkumar Hirani',2014,'Hindi',8.1,769,153),
('Tumbbad','Horror','Rahi Anil Barve',2018,'Hindi',8.2,13,104),
('Andhadhun','Thriller','Sriram Raghavan',2018,'Hindi',8.2,456,139),
('Drishyam','Thriller','Nishikant Kamat',2015,'Hindi',8.2,124,163),
('Uri','Action','Aditya Dhar',2019,'Hindi',8.2,342,138),
('Gully Boy','Drama','Zoya Akhtar',2019,'Hindi',7.9,237,154),
('Super 30','Drama','Vikas Bahl',2019,'Hindi',7.4,200,155),
('Lagaan','Drama','Ashutosh Gowariker',2001,'Hindi',8.1,65,224),
('Swades','Drama','Ashutosh Gowariker',2004,'Hindi',8.2,11,189),
('Rang De Basanti','Drama','Rakeysh Mehra',2006,'Hindi',8.1,127,157),
('Kahaani','Thriller','Sujoy Ghosh',2012,'Hindi',8.1,102,122),
('Queen','Drama','Vikas Bahl',2014,'Hindi',8.2,103,116),
('Lootera','Drama','Vikramaditya Motwane',2013,'Hindi',7.9,23,115),
('Newton','Drama','Amit Masurkar',2017,'Hindi',7.5,21,106),
('Masaan','Drama','Neeraj Ghaywan',2015,'Hindi',8.2,5,109),
('Pink','Thriller','Aniruddha Roy',2016,'Hindi',8.1,113,136),
('Article 15','Drama','Anubhav Sinha',2019,'Hindi',8.1,65,130),
('Talaash','Thriller','Reema Kagti',2012,'Hindi',7.7,146,140),
('Udta Punjab','Drama','Abhishek Chaubey',2016,'Hindi',7.8,63,148),
('A Wednesday','Thriller','Neeraj Pandey',2008,'Hindi',8.2,32,104),
('Trapped','Thriller','Vikramaditya Motwane',2017,'Hindi',7.8,2,105),
('Bard of Blood','Thriller','Ribhu Dasgupta',2019,'Hindi',7.1,0,55);

-- Q3
SELECT * FROM movies LIMIT 5;

-- Q4
SELECT title, rating FROM movies
ORDER BY rating DESC, movie_id LIMIT 5;

-- Q5
SELECT title, box_office_crore FROM movies
ORDER BY box_office_crore DESC LIMIT 1;

-- Q6
SELECT title, duration_minutes FROM movies
ORDER BY duration_minutes ASC LIMIT 3;

-- Q7
SELECT title, release_year FROM movies
ORDER BY release_year DESC, movie_id LIMIT 1;

-- Q8
SELECT * FROM movies
ORDER BY release_year ASC LIMIT 1;

-- Q9
SELECT * FROM movies
ORDER BY movie_id LIMIT 5 OFFSET 5;

-- Q10
SELECT * FROM movies
ORDER BY movie_id LIMIT 5 OFFSET 10;

-- Q11
SELECT * FROM movies
ORDER BY movie_id LIMIT 5 OFFSET 15;

-- Q12
SELECT * FROM movies
ORDER BY movie_id LIMIT 5 OFFSET 20;

-- Q13
SELECT CEIL(COUNT(*) / 5) AS Total_Pages
FROM movies;

-- Q14
SELECT CEIL(COUNT(*) / 8) AS Total_Pages
FROM movies;

-- Q15
SELECT title, genre, rating FROM movies
WHERE genre = 'Drama'
ORDER BY rating DESC, movie_id LIMIT 5;

-- Q16
SELECT title, rating FROM movies
WHERE rating = (
    SELECT DISTINCT rating FROM movies
    ORDER BY rating DESC LIMIT 1 OFFSET 1
)
ORDER BY movie_id LIMIT 1;

-- Q17
SELECT title, box_office_crore FROM movies
ORDER BY box_office_crore DESC
LIMIT 1 OFFSET 2;

-- Q18
SELECT title, duration_minutes FROM movies
ORDER BY duration_minutes DESC LIMIT 5;

-- Q19
SELECT * FROM movies
WHERE genre = 'Thriller'
ORDER BY rating DESC, movie_id LIMIT 4;

-- Q20
SELECT title, box_office_crore FROM movies
ORDER BY box_office_crore ASC LIMIT 5;

-- Q21
SELECT * FROM movies
WHERE release_year BETWEEN 2015 AND 2019
ORDER BY box_office_crore DESC LIMIT 3;

-- Q22
SELECT * FROM movies
ORDER BY rating DESC, movie_id
LIMIT 6 OFFSET 12;

-- Q23
SELECT director, box_office_crore FROM movies
ORDER BY box_office_crore DESC LIMIT 1;

-- Q24
SELECT * FROM movies
ORDER BY release_year ASC, movie_id
LIMIT 5 OFFSET 15;

-- Q25
SELECT * FROM movies
ORDER BY movie_id LIMIT 5 OFFSET 20;

-- Q26
SELECT title, box_office_crore FROM movies
WHERE release_year > 2015
ORDER BY box_office_crore DESC LIMIT 3;

-- Q27
SELECT * FROM movies
WHERE movie_id > 10
ORDER BY movie_id ASC LIMIT 5;

-- Q28
SELECT * FROM movies
WHERE genre IN ('Horror', 'Thriller')
ORDER BY rating DESC, movie_id LIMIT 3;

-- Q29
SELECT * FROM movies
ORDER BY box_office_crore DESC
LIMIT 5 OFFSET 3;

-- Q30
SELECT COUNT(*) AS Total_Movies,
CEIL(COUNT(*) / 5) AS Total_Pages
FROM movies;

SELECT * FROM movies
ORDER BY rating DESC, movie_id
LIMIT 5 OFFSET 5;
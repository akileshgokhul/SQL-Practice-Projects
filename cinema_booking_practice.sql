-- SQL Practice Project: Cinema Booking Database
-- Database: MySQL 8+
-- Run this script in MySQL Workbench or the MySQL command line.
-- This is a learning/demo project. Review and understand each query before
-- adding it to a public portfolio or sharing it with a recruiter.

CREATE DATABASE IF NOT EXISTS cinema_booking;
USE cinema_booking;

-- 1. Create tables
CREATE TABLE IF NOT EXISTS users (
    user_id INT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(120) UNIQUE,
    city VARCHAR(60)
);

CREATE TABLE IF NOT EXISTS movies (
    movie_id INT PRIMARY KEY,
    title VARCHAR(120) NOT NULL,
    genre VARCHAR(50),
    duration_minutes INT,
    release_year YEAR
);

CREATE TABLE IF NOT EXISTS screens (
    screen_id INT PRIMARY KEY,
    screen_name VARCHAR(50) NOT NULL
);

CREATE TABLE IF NOT EXISTS shows (
    show_id INT PRIMARY KEY,
    movie_id INT NOT NULL,
    screen_id INT NOT NULL,
    show_date DATE NOT NULL,
    show_time TIME NOT NULL,
    ticket_price DECIMAL(8,2) NOT NULL,
    FOREIGN KEY (movie_id) REFERENCES movies(movie_id),
    FOREIGN KEY (screen_id) REFERENCES screens(screen_id)
);

CREATE TABLE IF NOT EXISTS bookings (
    booking_id INT PRIMARY KEY,
    user_id INT NOT NULL,
    show_id INT NOT NULL,
    seats_booked INT NOT NULL,
    booking_date DATE NOT NULL,
    booking_status VARCHAR(20) NOT NULL,
    FOREIGN KEY (user_id) REFERENCES users(user_id),
    FOREIGN KEY (show_id) REFERENCES shows(show_id)
);

-- 2. Insert sample data
INSERT INTO users VALUES
(1, 'Arun Kumar', 'arun@example.com', 'Chennai'),
(2, 'Priya Raj', 'priya@example.com', 'Coimbatore'),
(3, 'Kavin S', 'kavin@example.com', 'Chennai'),
(4, 'Meena R', 'meena@example.com', 'Madurai'),
(5, 'Nila P', 'nila@example.com', 'Trichy');

INSERT INTO movies VALUES
(101, 'The Last Journey', 'Drama', 128, 2024),
(102, 'Code Hunters', 'Thriller', 142, 2025),
(103, 'Ocean Lights', 'Romance', 116, 2023),
(104, 'Beyond Earth', 'Sci-Fi', 135, 2025);

INSERT INTO screens VALUES
(1, 'Screen 1'),
(2, 'Screen 2');

INSERT INTO shows VALUES
(201, 101, 1, '2026-12-15', '10:00:00', 180.00),
(202, 102, 2, '2026-12-15', '14:00:00', 220.00),
(203, 103, 1, '2026-12-16', '18:30:00', 200.00),
(204, 104, 2, '2026-12-16', '20:00:00', 250.00),
(205, 101, 2, '2026-12-17', '11:00:00', 180.00);

INSERT INTO bookings VALUES
(301, 1, 201, 2, '2026-12-10', 'CONFIRMED'),
(302, 2, 202, 3, '2026-12-10', 'CONFIRMED'),
(303, 3, 201, 1, '2026-12-11', 'CANCELLED'),
(304, 1, 203, 2, '2026-12-11', 'CONFIRMED'),
(305, 4, 204, 4, '2026-12-11', 'CONFIRMED'),
(306, 5, 205, 2, '2026-12-12', 'PENDING');

-- 3. Basic SELECT, WHERE, ORDER BY
-- Q1. Display all movies.
SELECT * FROM movies;

-- Q2. Find movies longer than 120 minutes.
SELECT title, duration_minutes
FROM movies
WHERE duration_minutes > 120;

-- Q3. List users from Chennai in alphabetical order.
SELECT full_name, email
FROM users
WHERE city = 'Chennai'
ORDER BY full_name;

-- 4. Aggregate functions and GROUP BY
-- Q4. Count the number of movies in each genre.
SELECT genre, COUNT(*) AS movie_count
FROM movies
GROUP BY genre;

-- Q5. Find the total number of seats booked for each booking status.
SELECT booking_status, SUM(seats_booked) AS total_seats
FROM bookings
GROUP BY booking_status;

-- 5. JOIN operations
-- Q6. Show confirmed bookings with customer and movie details.
SELECT b.booking_id, u.full_name, m.title, b.seats_booked, b.booking_status
FROM bookings AS b
JOIN users AS u ON b.user_id = u.user_id
JOIN shows AS sh ON b.show_id = sh.show_id
JOIN movies AS m ON sh.movie_id = m.movie_id
WHERE b.booking_status = 'CONFIRMED';

-- Q7. Display every show with its movie title and screen name.
SELECT sh.show_id, m.title, sc.screen_name, sh.show_date, sh.show_time
FROM shows AS sh
JOIN movies AS m ON sh.movie_id = m.movie_id
JOIN screens AS sc ON sh.screen_id = sc.screen_id
ORDER BY sh.show_date, sh.show_time;

-- 6. Subqueries
-- Q8. Find movies whose duration is above the average movie duration.
SELECT title, duration_minutes
FROM movies
WHERE duration_minutes > (
    SELECT AVG(duration_minutes) FROM movies
);

-- Q9. Find users who have made at least one confirmed booking.
SELECT full_name
FROM users
WHERE user_id IN (
    SELECT user_id
    FROM bookings
    WHERE booking_status = 'CONFIRMED'
);

-- 7. CASE expression
-- Q10. Categorize shows by ticket price.
SELECT show_id, ticket_price,
       CASE
           WHEN ticket_price >= 230 THEN 'Premium'
           WHEN ticket_price >= 190 THEN 'Standard'
           ELSE 'Economy'
       END AS price_category
FROM shows;

-- 8. UPDATE and DELETE examples (run carefully)
-- Uncomment only if you want to practise modifying data.
-- UPDATE bookings SET booking_status = 'CONFIRMED' WHERE booking_id = 306;
-- DELETE FROM bookings WHERE booking_id = 306;

-- 9. Challenge questions (try these yourself)
-- C1. Find the customer who booked the greatest total number of seats.
-- C2. Calculate confirmed booking revenue for each movie.
-- C3. Find movies that have no bookings.
-- C4. Show the number of bookings made by each user, including users with zero bookings.
-- C5. Find the second-highest ticket price.

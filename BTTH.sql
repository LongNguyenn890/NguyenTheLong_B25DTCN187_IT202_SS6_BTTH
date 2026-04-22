CREATE DATABASE hotel_management;
USE hotel_management;

CREATE TABLE users (
    user_id INT PRIMARY KEY,
    full_name VARCHAR(100)
);

CREATE TABLE hotels (
    hotel_id INT PRIMARY KEY,
    star_rating INT CHECK (star_rating BETWEEN 1 AND 5)
);

CREATE TABLE bookings (
    booking_id INT PRIMARY KEY,
    status varchar(50),
    price decimal(10,2),
    user_id int,
    hotel_id int,
    foreign key (user_id) references users (user_id),
    foreign key (hotel_id) references hotels (hotel_id)
);

INSERT INTO users (user_id, full_name) VALUES
(1, 'Nguyen Van A'),
(2, 'Tran Thi B'),
(3, 'Le Van C'),
(4, 'Pham Thi D'),
(5, 'Hoang Van E');

INSERT INTO hotels (hotel_id, star_rating) VALUES
(1, 5),
(2, 4),
(3, 3);


INSERT INTO bookings (booking_id, status, price, user_id, hotel_id) VALUES
(1, 'COMPLETED', 20000000, 1, 1),
(2, 'COMPLETED', 18000000, 1, 1),
(3, 'COMPLETED', 15000000, 1, 1),
(4, 'COMPLETED', 30000000, 2, 1),
(5, 'COMPLETED', 25000000, 2, 1),
(6, 'COMPLETED', 20000000, 3, 1),
(7, 'COMPLETED', 20000000, 3, 1),
(8, 'COMPLETED', 30000000, 4, 2),
(9, 'COMPLETED', 25000000, 4, 2),
(10, 'CANCELLED', 60000000, 5, 1),
(11, 'COMPLETED', 10000000, 1, 2),
(12, 'COMPLETED', 5000000, 2, 3),
(13, 'COMPLETED', 7000000, 4, 3),

(14, 'PENDING', 12000000, 3, 2),
(15, 'COMPLETED', 8000000, 5, 2),
(16, 'CANCELLED', 9000000, 2, 2),

(17, 'COMPLETED', 22000000, 1, 3),
(18, 'COMPLETED', 18000000, 2, 3),
(19, 'COMPLETED', 15000000, 4, 1),
(20, 'COMPLETED', 10000000, 5, 3);


SELECT users.full_name, hotels.star_rating, SUM(bookings.price) AS total_price
FROM users
JOIN bookings ON users.user_id = bookings.user_id
JOIN hotels ON hotels.hotel_id = bookings.hotel_id
WHERE bookings.status = 'COMPLETED'
GROUP BY hotels.star_rating, users.full_name
HAVING total_price > 50000000
ORDER BY hotels.star_rating DESC, total_price DESC





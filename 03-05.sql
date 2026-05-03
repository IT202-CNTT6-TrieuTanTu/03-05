	CREATE DATABASE movie_dtb2;
	USE movie_dtb2;


	CREATE TABLE movies (
		id INT AUTO_INCREMENT PRIMARY KEY,
		title VARCHAR(255) NOT NULL,
		duration_minutes INT NOT NULL,
		age_restriction INT DEFAULT 0
	);

	CREATE TABLE rooms (
		id INT AUTO_INCREMENT PRIMARY KEY,
		name VARCHAR(100) NOT NULL,
		max_seats INT NOT NULL,
		status VARCHAR(20) DEFAULT 'active'
	);

	CREATE TABLE showtimes (
		id INT AUTO_INCREMENT PRIMARY KEY,
		movie_id INT,
		room_id INT,
		show_time DATETIME NOT NULL,
		ticket_price DECIMAL(10, 2) CHECK (ticket_price >= 0),
		FOREIGN KEY (movie_id) REFERENCES movies(id),
		FOREIGN KEY (room_id) REFERENCES rooms(id)
	);

	CREATE TABLE bookings (
		id INT AUTO_INCREMENT PRIMARY KEY,
		showtime_id INT,
		customer_name VARCHAR(255) NOT NULL,
		phone VARCHAR(20),
		booking_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
		FOREIGN KEY (showtime_id) REFERENCES showtimes(id) ON DELETE CASCADE
	);
	INSERT INTO rooms (name, max_seats, status) VALUES  
	('IMAX Theater', 300, 'active'), 
	('Gold Class', 50, 'active'),   
	('Standard Room 03', 150, 'maintenance');

	INSERT INTO movies (title, duration_minutes, age_restriction) VALUES 
	('Avengers: Secret Wars', 180, 13),
	('The Conjuring: Last Rites', 110, 18), 
	('Dune: Part Three', 165, 13),
	('Toy Story 5', 100, 0);

	INSERT INTO showtimes (movie_id, room_id, show_time, ticket_price) VALUES 
	(1, 1, '2026-05-01 19:00:00', 150.00),
	(2, 2, '2026-05-01 21:30:00', 250.00),
	(3, 1, '2026-05-02 14:00:00', 120.00),
	(4, 2, '2026-05-02 10:00:00', 200.00),
	(1, 1, '2026-05-02 20:00:00', 150.00);

	INSERT INTO bookings (showtime_id, customer_name, phone) VALUES 
	(1, 'Nguyen Van A', '0901234567'),
	(1, 'Tran Thi B', '0907654321'),
	(2, 'Le Van C', '0912345678'),
	(2, 'Pham Minh D', '0988888888'),
	(3, 'Hoang Anh E', '0977777777'),
	(3, 'Ngo Gia F', '0966666666'),
	(4, 'Vu Duc G', '0955555555'),
	(4, 'Dang Thu H', '0944444444'),
	(5, 'Bui Quang I', '0933333333'),
	(5, 'Do Kim J', '0922222222');


	UPDATE rooms 
	SET status = 'maintenance' 
	WHERE id = 1;


	UPDATE showtimes 
	SET room_id = 2 
	WHERE room_id = 1;

	SET sql_safe_updates = 0;

	DELETE FROM bookings 
	WHERE phone = '0987654321';

	DELETE FROM showtimes WHERE movie_id = 3;
	DELETE FROM movies WHERE id = 3;

SELECT * FROM movies 
WHERE duration_minutes >= 90 AND duration_minutes <= 120;

SELECT * FROM bookings 
WHERE showtime_id = 2;

SELECT * FROM movies 
WHERE age_restriction = 18 OR duration_minutes > 150;

SELECT * FROM showtimes 
WHERE ticket_price > 100 AND MONTH(show_time) = 5;

CREATE DATABASE SS6BAI2;
USE SS6BAI2;
CREATE TABLE Rooms (
    room_id INT PRIMARY KEY,
    hotel_id INT,
    room_name VARCHAR(100),
    price_per_night DECIMAL(18, 2)
);

INSERT INTO Rooms (room_id, hotel_id, room_name, price_per_night) VALUES
(1, 101, 'Standard Room', 500000),
(2, 101, 'Deluxe Room', 800000),
(3, 102, 'Superior Room', 1200000),
(4, 102, 'Penthouse', 5000000),
(5, 103, 'Budget Single', 300000);
SELECT 
    hotel_id, 
    MIN(price_per_night) AS min_price
FROM 
    Rooms
GROUP BY 
    hotel_id;
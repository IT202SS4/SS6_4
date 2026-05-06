CREATE DATABASE AwardSystem;
USE AwardSystem;


CREATE TABLE Bookings (
    booking_id INT PRIMARY KEY,
    hotel_id INT,
    total_price DECIMAL(18, 2),
    status VARCHAR(20)
);


INSERT INTO Bookings (booking_id, hotel_id, total_price, status) VALUES 
(1, 101, 3500000, 'COMPLETED'), (2, 101, 4000000, 'COMPLETED'), 
(3, 102, 1000000, 'CANCELLED'), (4, 102, 5000000, 'COMPLETED'); 

SELECT 
    hotel_id
FROM Bookings
WHERE status = 'COMPLETED'            
GROUP BY hotel_id                    
HAVING 
    COUNT(booking_id) >= 50            
    AND AVG(total_price) > 3000000;   
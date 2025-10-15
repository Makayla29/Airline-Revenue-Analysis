
-- Airline Revenue Analysis Database

CREATE TABLE Flights (
    flight_id INT PRIMARY KEY,
    route VARCHAR(50),
    date DATE,
    base_price DECIMAL(8,2),
    seats_available INT
);

CREATE TABLE Passengers (
    passenger_id INT PRIMARY KEY,
    name VARCHAR(100),
    loyalty_status VARCHAR(20)
);

CREATE TABLE Bookings (
    booking_id INT PRIMARY KEY,
    flight_id INT,
    passenger_id INT,
    booking_date DATE,
    ticket_price DECIMAL(8,2),
    FOREIGN KEY (flight_id) REFERENCES Flights(flight_id),
    FOREIGN KEY (passenger_id) REFERENCES Passengers(passenger_id)
);

-- Total revenue by route
SELECT f.route, SUM(b.ticket_price) AS total_revenue
FROM Flights f
JOIN Bookings b ON f.flight_id = b.flight_id
GROUP BY f.route
ORDER BY total_revenue DESC;

-- Seat utilization rate per flight
SELECT f.flight_id, f.route,
       COUNT(b.booking_id) * 100.0 / f.seats_available AS seat_utilization
FROM Flights f
LEFT JOIN Bookings b ON f.flight_id = b.flight_id
GROUP BY f.flight_id, f.route, f.seats_available;

-- Most profitable routes
SELECT route, SUM(ticket_price) AS revenue
FROM Flights f
JOIN Bookings b ON f.flight_id = b.flight_id
GROUP BY route
HAVING SUM(ticket_price) > 50000
ORDER BY revenue DESC;

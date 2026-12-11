-- =================================
-- PROJECT: EventPro
-- SPRINT: 1 - DATABASE
-- =================================



SELECT * FROM Venue;
INSERT INTO Venue (VenueName, City, Capacity)
VALUES
('Chennai Convention Centre', 'Chennai', 1000),
('Grand Palace', 'Bangalore', 1500),
('City Auditorium', 'Coimbatore', 800),
('Royal Arena', 'Hyderabad', 2000),
('Green Garden', 'Chennai', 500),
('Metro Hall', 'Mumbai', 1200),
('Sunshine Stadium', 'Delhi', 5000),
('Blue Ocean Hall', 'Kochi', 700),
('Star Convention', 'Pune', 900),
('Dream Arena', 'Madurai', 1100);
INSERT INTO Event
(EventName, VenueID, EventDate, TicketsSold, Status)
VALUES
('Tech Conference', 1, '2027-01-10 10:00:00', 0, 'Scheduled'),
('Music Festival', 2, '2027-01-15 18:00:00', 0, 'Scheduled'),
('Business Summit', 3, '2027-02-05 09:00:00', 0, 'Scheduled'),
('Food Carnival', 4, '2027-02-12 11:00:00', 0, 'Scheduled'),
('College Fest', 5, '2027-03-01 16:00:00', 0, 'Scheduled'),
('Startup Expo', 6, '2027-03-10 10:00:00', 0, 'Scheduled'),
('Sports Meet', 7, '2027-03-20 08:00:00', 0, 'Scheduled'),
('Art Exhibition', 8, '2027-04-05 10:00:00', 0, 'Scheduled'),
('Dance Show', 9, '2027-04-15 18:00:00', 0, 'Scheduled'),
('Cultural Festival', 10, '2027-04-25 17:00:00', 0, 'Scheduled');
SELECT * FROM Event;
SELECT VenueID, VenueName FROM Venue;
INSERT INTO Attendee (FirstName, LastName, Email)
VALUES
('Arun', 'Kumar', 'arun@gmail.com'),
('Priya', 'Sharma', 'priya@gmail.com'),
('Rahul', 'Raj', 'rahul@gmail.com'),
('Sneha', 'Devi', 'sneha@gmail.com'),
('Karthik', 'Raja', 'karthik@gmail.com'),
('Divya', 'Lakshmi', 'divya@gmail.com'),
('Vijay', 'Anand', 'vijay@gmail.com'),
('Meena', 'Kumari', 'meena@gmail.com'),
('Ajay', 'Krishnan', 'ajay@gmail.com'),
('Nisha', 'Rani', 'nisha@gmail.com');

INSERT INTO Vendor (VendorName, ServiceType)
VALUES
('ABC Catering', 'Food'),
('Royal Decor', 'Decoration'),
('Sound Masters', 'Audio'),
('Light Works', 'Lighting'),
('Event Security', 'Security'),
('Photo Studio', 'Photography'),
('Digital Media', 'Marketing'),
('Travel Connect', 'Transportation'),
('Stage Creators', 'Stage Setup'),
('Print Hub', 'Printing');

INSERT INTO Ticket
(EventID, AttendeeID, TicketType, Price, PurchaseDate)
VALUES
(11, 1, 'Regular', 500.00, NOW()),
(12, 2, 'VIP', 1500.00, NOW()),
(13, 3, 'Regular', 700.00, NOW()),
(14, 4, 'Premium', 1200.00, NOW()),
(15, 5, 'Regular', 400.00, NOW()),
(16, 6, 'VIP', 2000.00, NOW()),
(17, 7, 'Regular', 600.00, NOW()),
(18, 8, 'Premium', 1000.00, NOW()),
(19, 9, 'Regular', 500.00, NOW()),
(20, 10, 'VIP', 1800.00, NOW());
SELECT EventID, EventName FROM Event;
INSERT INTO VendorBooking
(EventID, VendorID, BookingDate, Cost)
VALUES
(11, 1, '2026-12-01', 10000.00),
(12, 2, '2026-12-02', 15000.00),
(13, 3, '2026-12-03', 8000.00),
(14, 4, '2026-12-04', 12000.00),
(15, 5, '2026-12-05', 9000.00),
(16, 6, '2026-12-06', 7000.00),
(17, 7, '2026-12-07', 6000.00),
(18, 8, '2026-12-08', 11000.00),
(19, 9, '2026-12-09', 13000.00),
(20, 10, '2026-12-10', 5000.00);

INSERT INTO Ticket
(EventID, AttendeeID, TicketType, Price, PurchaseDate)
SELECT
    11 + MOD(n, 10),
    1 + MOD(n, 10),
    'Regular',
    500.00,
    NOW()
FROM (
    SELECT a.n + b.n * 10 + c.n * 100 AS n
    FROM
    (SELECT 0 AS n UNION ALL SELECT 1 UNION ALL SELECT 2 UNION ALL SELECT 3 UNION ALL SELECT 4
     UNION ALL SELECT 5 UNION ALL SELECT 6 UNION ALL SELECT 7 UNION ALL SELECT 8 UNION ALL SELECT 9) a
    CROSS JOIN
    (SELECT 0 AS n UNION ALL SELECT 1 UNION ALL SELECT 2 UNION ALL SELECT 3 UNION ALL SELECT 4
     UNION ALL SELECT 5 UNION ALL SELECT 6 UNION ALL SELECT 7 UNION ALL SELECT 8 UNION ALL SELECT 9) b
    CROSS JOIN
    (SELECT 0 AS n UNION ALL SELECT 1) c
) numbers
WHERE n < 190;

SELECT COUNT(*) AS TotalTickets FROM Ticket;
SHOW TABLES;

SELECT
    TABLE_NAME,
    CONSTRAINT_NAME,
    CONSTRAINT_TYPE
FROM INFORMATION_SCHEMA.TABLE_CONSTRAINTS
WHERE TABLE_SCHEMA = 'EventProDB'
ORDER BY TABLE_NAME;


SHOW CREATE TABLE Ticket;
SHOW CREATE TABLE VendorBooking;

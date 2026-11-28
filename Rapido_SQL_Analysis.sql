SELECT COUNT(*) AS Total_Bookings,
       SUM(BookingStatus = 'Cancelled') AS Cancelled,
       ROUND(100.0 * SUM(BookingStatus = 'Cancelled') / COUNT(*), 1) AS Cancellation_Pct
FROM bookings;

SELECT City, COUNT(*) AS Bookings,
       ROUND(100.0 * SUM(BookingStatus = 'Cancelled') / COUNT(*), 1) AS Cancellation_Pct
FROM bookings
GROUP BY City
ORDER BY Cancellation_Pct DESC;

SELECT VehicleType, COUNT(*) AS Bookings,
       ROUND(100.0 * SUM(BookingStatus = 'Cancelled') / COUNT(*), 1) AS Cancellation_Pct
FROM bookings
GROUP BY VehicleType
ORDER BY Cancellation_Pct DESC;

SELECT DATE_FORMAT(Date, '%Y-%m') AS Month,
       SUM(BookingValue) AS Revenue,
       ROUND(100.0 * SUM(BookingStatus = 'Cancelled') / COUNT(*), 1) AS Cancellation_Pct
FROM bookings
GROUP BY DATE_FORMAT(Date, '%Y-%m')
ORDER BY Month;

SELECT VehicleType, COUNT(*) AS Completed_Rides,
       ROUND(AVG(BookingValue), 1) AS Avg_Fare
FROM bookings
WHERE BookingStatus = 'Completed'
GROUP BY VehicleType
ORDER BY Avg_Fare DESC;

-- Booking status distribution
SELECT booking_status, COUNT(*) AS total_bookings
FROM uber_bookings
GROUP BY booking_status
ORDER BY total_bookings DESC;

-- Completed rides by vehicle
SELECT
    vehicle_type,
    COUNT(*) AS completed_rides,
    ROUND(AVG(booking_value), 2) AS avg_booking_value,
    ROUND(AVG(ride_distance), 2) AS avg_ride_distance
FROM uber_bookings
WHERE booking_status = 'Completed'
GROUP BY vehicle_type
ORDER BY completed_rides DESC;

-- Top pickup locations
SELECT pickup_location, COUNT(*) AS total_bookings
FROM uber_bookings
GROUP BY pickup_location
ORDER BY total_bookings DESC
LIMIT 10;

-- Cancellation reasons (keep NULL as an actual missing reason)
SELECT
    reason_for_cancelling_by_customer,
    COUNT(*) AS cancellations
FROM uber_bookings
WHERE booking_status = 'Cancelled by Customer'
GROUP BY reason_for_cancelling_by_customer
ORDER BY cancellations DESC;

-- Payment method distribution for completed rides
SELECT payment_method, COUNT(*) AS completed_rides
FROM uber_bookings
WHERE booking_status = 'Completed'
GROUP BY payment_method
ORDER BY completed_rides DESC;

-- Completed ride value and distance summary
SELECT
    COUNT(*) AS completed_rides,
    ROUND(SUM(booking_value), 2) AS recorded_booking_value,
    ROUND(AVG(booking_value), 2) AS avg_booking_value,
    ROUND(AVG(ride_distance), 2) AS avg_ride_distance
FROM uber_bookings
WHERE booking_status = 'Completed';
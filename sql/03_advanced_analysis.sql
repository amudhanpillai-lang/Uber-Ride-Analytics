-- Booking outcomes and share of all bookings
SELECT
    booking_status,
    COUNT(*) AS total_bookings,
    ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER (), 2) AS booking_pct
FROM uber_bookings
GROUP BY booking_status
ORDER BY total_bookings DESC;

-- Demand by hour
SELECT
    EXTRACT(HOUR FROM booking_datetime)::INT AS booking_hour,
    COUNT(*) AS total_bookings
FROM uber_bookings
GROUP BY booking_hour
ORDER BY booking_hour;

-- Monthly completed ride value
SELECT
    DATE_TRUNC('month', booking_datetime)::DATE AS booking_month,
    COUNT(*) AS completed_rides,
    ROUND(SUM(booking_value), 2) AS recorded_booking_value
FROM uber_bookings
WHERE booking_status = 'Completed'
GROUP BY booking_month
ORDER BY booking_month;

-- Driver cancellation reasons by vehicle
SELECT
    vehicle_type,
    driver_cancellation_reason,
    COUNT(*) AS cancellations
FROM uber_bookings
WHERE booking_status = 'Cancelled by Driver'
GROUP BY vehicle_type, driver_cancellation_reason
ORDER BY cancellations DESC;

-- Most common routes
SELECT
    pickup_location,
    drop_location,
    COUNT(*) AS total_bookings,
    ROUND(AVG(ride_distance), 2) AS avg_ride_distance
FROM uber_bookings
GROUP BY pickup_location, drop_location
ORDER BY total_bookings DESC
LIMIT 20;

-- Booking category
SELECT
    booking_status,
    CASE
        WHEN booking_status = 'Completed' THEN 'Successful'
        WHEN booking_status IN (
            'Cancelled by Customer', 'Cancelled by Driver'
        ) THEN 'Cancelled'
        WHEN booking_status = 'Incomplete' THEN 'Incomplete'
        WHEN booking_status = 'No Driver Found' THEN 'Unassigned'
        ELSE 'Other'
    END AS booking_category,
    COUNT(*) AS total_bookings
FROM uber_bookings
GROUP BY booking_status
ORDER BY total_bookings DESC;
CREATE OR REPLACE VIEW vw_booking_overview AS
SELECT
    booking_status,
    COUNT(*) AS total_bookings,
    ROUND(
        100.0 * COUNT(*) / SUM(COUNT(*)) OVER (),
        2
    ) AS booking_percentage
FROM uber_bookings
GROUP BY booking_status;

CREATE OR REPLACE VIEW vw_vehicle_performance AS
SELECT
    vehicle_type,
    COUNT(*) AS total_bookings,
    COUNT(*) FILTER (
        WHERE booking_status = 'Completed'
    ) AS completed_rides,
    ROUND(AVG(booking_value) FILTER (
        WHERE booking_status = 'Completed'
    ), 2) AS avg_completed_booking_value,
    ROUND(SUM(booking_value) FILTER (
        WHERE booking_status = 'Completed'
    ), 2) AS completed_recorded_value,
    ROUND(AVG(ride_distance) FILTER (
        WHERE booking_status = 'Completed'
    ), 2) AS avg_completed_distance
FROM uber_bookings
GROUP BY vehicle_type;

CREATE OR REPLACE VIEW vw_location_performance AS
SELECT
    pickup_location,
    COUNT(*) AS total_bookings,
    COUNT(*) FILTER (
        WHERE booking_status = 'Completed'
    ) AS completed_rides,
    COUNT(*) FILTER (
        WHERE booking_status = 'Cancelled by Customer'
    ) AS customer_cancellations,
    COUNT(*) FILTER (
        WHERE booking_status = 'Cancelled by Driver'
    ) AS driver_cancellations
FROM uber_bookings
GROUP BY pickup_location;

CREATE OR REPLACE VIEW vw_monthly_performance AS
SELECT
    DATE_TRUNC('month', booking_datetime)::DATE AS booking_month,
    COUNT(*) AS total_bookings,
    COUNT(*) FILTER (
        WHERE booking_status = 'Completed'
    ) AS completed_rides,
    ROUND(SUM(booking_value) FILTER (
        WHERE booking_status = 'Completed'
    ), 2) AS completed_recorded_value
FROM uber_bookings
GROUP BY booking_month;

CREATE INDEX IF NOT EXISTS idx_uber_bookings_status
    ON uber_bookings(booking_status);
CREATE INDEX IF NOT EXISTS idx_uber_bookings_datetime
    ON uber_bookings(booking_datetime);
CREATE INDEX IF NOT EXISTS idx_uber_bookings_vehicle
    ON uber_bookings(vehicle_type);
CREATE INDEX IF NOT EXISTS idx_uber_bookings_pickup
    ON uber_bookings(pickup_location);

-- Example query plan
EXPLAIN ANALYZE
SELECT *
FROM uber_bookings
WHERE booking_status = 'Completed';
-- Rank pickup locations by booking volume
WITH pickup_counts AS (
    SELECT pickup_location, COUNT(*) AS total_bookings
    FROM uber_bookings
    GROUP BY pickup_location
)
SELECT
    pickup_location,
    total_bookings,
    DENSE_RANK() OVER (ORDER BY total_bookings DESC) AS location_rank
FROM pickup_counts
ORDER BY location_rank, pickup_location;

-- Monthly booking change
WITH monthly_bookings AS (
    SELECT
        DATE_TRUNC('month', booking_datetime)::DATE AS booking_month,
        COUNT(*) AS total_bookings
    FROM uber_bookings
    GROUP BY booking_month
),
with_previous AS (
    SELECT
        booking_month,
        total_bookings,
        LAG(total_bookings) OVER (ORDER BY booking_month) AS previous_month
    FROM monthly_bookings
)
SELECT
    booking_month,
    total_bookings,
    previous_month,
    ROUND(
        100.0 * (total_bookings - previous_month)
        / NULLIF(previous_month, 0),
        2
    ) AS growth_pct
FROM with_previous
ORDER BY booking_month;

-- Running total of recorded value for completed rides
WITH monthly_value AS (
    SELECT
        DATE_TRUNC('month', booking_datetime)::DATE AS booking_month,
        SUM(booking_value) AS recorded_value
    FROM uber_bookings
    WHERE booking_status = 'Completed'
    GROUP BY booking_month
)
SELECT
    booking_month,
    ROUND(recorded_value, 2) AS monthly_value,
    ROUND(
        SUM(recorded_value) OVER (ORDER BY booking_month),
        2
    ) AS cumulative_value
FROM monthly_value
ORDER BY booking_month;

-- Compare vehicle booking value with the overall completed-ride average
WITH vehicle_value AS (
    SELECT vehicle_type, AVG(booking_value) AS avg_value
    FROM uber_bookings
    WHERE booking_status = 'Completed'
    GROUP BY vehicle_type
)
SELECT
    vehicle_type,
    ROUND(avg_value, 2) AS vehicle_avg_value,
    ROUND(AVG(avg_value) OVER (), 2) AS overall_vehicle_avg
FROM vehicle_value
ORDER BY vehicle_avg_value DESC;
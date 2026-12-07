SELECT copies_per_booking, COUNT(*) AS booking_id_count
FROM (
    SELECT booking_id, COUNT(*) AS copies_per_booking
    FROM uber_bookings
    GROUP BY booking_id
) counts
GROUP BY copies_per_booking
ORDER BY copies_per_booking;
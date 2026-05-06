SELECT user_id, COUNT(*) AS total_bookings,
    -- Kỹ thuật đếm có điều kiện
    COUNT(CASE WHEN status = 'CANCELLED' THEN 1 END) AS cancelled_bookings
FROM bookings
GROUP BY user_id
HAVING total_bookings >= 10 AND cancelled_bookings > 5;
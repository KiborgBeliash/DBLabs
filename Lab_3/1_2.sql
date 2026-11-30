-- интервалы между полётами пасажиров
SELECT
    p.passenger_id,
    p.last_name || ' ' || p.first_name AS passenger_name,
    f.flight_number,
    f.departure_time                   AS current_flight_time,

    lag(f.departure_time) OVER (
        PARTITION BY p.passenger_id
        ORDER BY f.departure_time
    )                                  AS previous_flight_time,

    extract(day from (f.departure_time -
        lag(f.departure_time) OVER (
            PARTITION BY p.passenger_id
            ORDER BY f.departure_time
        )))                            AS days_since_last_flight

FROM bookings b
JOIN flights f    ON f.flight_id     = b.flight_id
JOIN passengers p ON p.passenger_id = b.passenger_id
WHERE b.booking_status = 'completed'
ORDER BY p.passenger_id, f.departure_time;
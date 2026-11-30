-- MV для рейтинга пассажиров по месяцам

DROP MATERIALIZED VIEW IF EXISTS mv_passenger_monthly_ranking;

CREATE MATERIALIZED VIEW mv_passenger_monthly_ranking AS
WITH passenger_monthly AS (
    SELECT
        p.passenger_id,
        p.last_name || ' ' || p.first_name AS passenger_name,
        to_char(b.booking_date, 'YYYY-MM') AS month,
        coalesce(sum(b.price), 0)          AS total_spent
    FROM passengers p
    LEFT JOIN bookings b
        ON b.passenger_id = p.passenger_id
       AND b.booking_status IN ('completed', 'confirmed')
    GROUP BY p.passenger_id, p.last_name, p.first_name, to_char(b.booking_date, 'YYYY-MM')
)
SELECT
    month,
    passenger_id,
    passenger_name,
    total_spent,
    rank() OVER (PARTITION BY month ORDER BY total_spent DESC) AS rank_in_month
FROM passenger_monthly;

SELECT * FROM mv_passenger_monthly_ranking
WHERE month = '2026-09' AND rank_in_month = 1;

INSERT INTO bookings
    (booking_id, passenger_id, flight_id, tariff_id, seat_number, price, booking_date, booking_status)
VALUES
    (100, 9, 19, 1, 'Z99', 99999.99, '2026-09-15 10:00:00', 'completed');

SELECT * FROM mv_passenger_monthly_ranking
WHERE month = '2026-09' AND passenger_id = 9;

REFRESH MATERIALIZED VIEW mv_passenger_monthly_ranking;

SELECT * FROM mv_passenger_monthly_ranking
WHERE month = '2026-09' AND passenger_id = 9;

DELETE FROM bookings WHERE booking_id = 100;
REFRESH MATERIALIZED VIEW mv_passenger_monthly_ranking;
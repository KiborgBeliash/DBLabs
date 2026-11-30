-- сохраняем рейтинг из 1.1 как VIEW
DROP VIEW IF EXISTS v_passenger_monthly_ranking;

CREATE VIEW v_passenger_monthly_ranking AS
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

SELECT *
FROM v_passenger_monthly_ranking
WHERE rank_in_month <= 3
ORDER BY month, rank_in_month;
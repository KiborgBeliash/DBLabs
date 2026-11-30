-- доля каждой брони в выручке тарифа
SELECT
    t.tariff_name,
    b.booking_id,
    b.price                            AS booking_price,

    sum(b.price) OVER (PARTITION BY t.tariff_id) AS tariff_total_revenue,

    round(100.0 * b.price / sum(b.price) OVER (PARTITION BY t.tariff_id), 2) AS share_percent

FROM bookings b
JOIN tariffs t ON t.tariff_id = b.tariff_id
WHERE b.booking_status IN ('completed', 'confirmed')
ORDER BY t.tariff_name, b.price DESC;
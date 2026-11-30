-- единый список активных броней
DROP VIEW IF EXISTS v_active_bookings_detail;

CREATE VIEW v_active_bookings_detail AS
SELECT
    b.booking_id,
    p.passenger_id,
    p.last_name || ' ' || p.first_name AS passenger_full_name,
    f.flight_number,
    ad.city                            AS departure_city,
    aa.city                            AS arrival_city,
    t.tariff_name                      AS tariff_class,
    b.seat_number,
    b.price,
    b.booking_status,
    b.booking_date,
    f.departure_time                   AS flight_departure_time
FROM bookings b
JOIN passengers p ON p.passenger_id = b.passenger_id
JOIN flights f    ON f.flight_id     = b.flight_id
JOIN airports ad  ON ad.airport_id   = f.departure_airport_id
JOIN airports aa  ON aa.airport_id   = f.arrival_airport_id
JOIN tariffs t    ON t.tariff_id     = b.tariff_id
WHERE b.booking_status IN ('created', 'confirmed');

SELECT booking_id, booking_status FROM v_active_bookings_detail WHERE booking_id = 41;
UPDATE bookings SET booking_status = 'cancelled' WHERE booking_id = 41;
SELECT count(*) AS after_cancel FROM v_active_bookings_detail WHERE booking_id = 41;
UPDATE bookings SET booking_status = 'created' WHERE booking_id = 41;
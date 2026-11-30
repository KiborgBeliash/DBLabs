DROP VIEW IF EXISTS v_domestic_economy_prices;

CREATE VIEW v_domestic_economy_prices AS
SELECT
    booking_id,
    passenger_id,
    flight_id,
    tariff_id,
    seat_number,
    price,
    booking_status
FROM bookings
WHERE tariff_id IN (1, 3)
WITH CHECK OPTION;

UPDATE v_domestic_economy_prices
SET price = 5500.00
WHERE booking_id = 31;

SELECT booking_id, tariff_id, price FROM bookings WHERE booking_id = 31;

UPDATE v_domestic_economy_prices
SET tariff_id = 2
WHERE booking_id = 31;

UPDATE v_domestic_economy_prices
SET price = 99999
WHERE booking_id = 8;
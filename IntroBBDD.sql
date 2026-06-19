
-- 1. Vuelos y sus identificadores con estado 'On Time'

SELECT flight_id, flight_no, status 
FROM flights 
WHERE status = 'On Time';

-- 2. Todas las columnas de 'bookings' con un importe total superior a 1,000,000 Rublos

SELECT * FROM bookings 
WHERE total_amount > 1000000;


-- 3. Todas las columnas de los modelos de aviones disponibles

SELECT * FROM aircrafts_data;

-- 4. Identificadores de vuelos operados con un Boeing 737 (Código de avión = 733)

SELECT flight_id, flight_no, aircraft_code 
FROM flights 
WHERE aircraft_code = '733';


-- 5. Información detallada de los tickets comprados por personas llamadas Irina

SELECT * FROM tickets 
WHERE passenger_name LIKE 'IRINA %';

-- 6. Ciudades que tienen más de un aeropuerto

SELECT city, COUNT(*) AS total_aeropuertos
FROM airports
GROUP BY city
HAVING COUNT(*) > 1;

-- 7. Número de vuelos por modelo de avión

SELECT aircraft_code, COUNT(*) AS total_vuelos
FROM flights
GROUP BY aircraft_code;

-- 8. Reservas con más de un billete (varios pasajeros)

SELECT book_ref, COUNT(*) AS total_billetes
FROM tickets
GROUP BY book_ref
HAVING COUNT(*) > 1;

-- 9. Vuelos con un retraso en la salida superior a una hora

SELECT flight_id, flight_no, scheduled_departure, actual_departure
FROM flights
WHERE actual_departure > scheduled_departure + INTERVAL '1 hour';
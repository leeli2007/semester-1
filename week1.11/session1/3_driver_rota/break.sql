-- Update data
UPDATE driver_rota
SET mgr_phone = 'NEW_PHONE_NUMBER'
WHERE driver_name = 'Priya Shah'
  AND shift_date = '2026-12-01';

SELECT driver_name, shift_date, zone_manager, mgr_phone
FROM driver_rota
WHERE driver_name = 'Priya Shah'
  AND shift_date = '2026-12-01';

-- Insert data
INSERT INTO driver_rota (driver_id, driver_name)
VALUES (13, 'Leo Grant');

-- Delete data
SELECT *
FROM driver_rota
WHERE driver_name = 'Amira Haddad';

DELETE FROM driver_rota
WHERE driver_name = 'Amira Haddad';

SELECT *
FROM driver_rota
WHERE driver_name = 'Amira Haddad';
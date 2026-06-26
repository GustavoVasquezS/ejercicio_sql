-- Actividad 4 - Finanzas Personales

-- 1 ¿A quién(es) le debo más dinero y cuánto?
SELECT nombre, le_debo
FROM finanzas_personales
WHERE le_debo = (SELECT MAX(le_debo) FROM finanzas_personales);


-- 2 ¿Quién(es) me debe(n) más dinero y cuánto?
SELECT nombre, me_debe
FROM finanzas_personales
WHERE me_debe = (SELECT MAX(me_debe) FROM finanzas_personales);


-- 3 ¿Cuánto dinero debo en total?
SELECT SUM(le_debo) AS total_deuda
FROM finanzas_personales;


-- 4 ¿Cuánto dinero debo en promedio?
SELECT ROUND(AVG(le_debo), 2) AS promedio_deuda
FROM finanzas_personales
WHERE le_debo > 0;


-- 5 ¿Cuántos meses demoraría en saldar la deuda pagando máximo una cuota al mes?

-- Respuesta estándar (total de meses):
SELECT SUM(cuotas_pagar) AS meses
FROM finanzas_personales;

-- Respuesta experta muestra en años y meses:
SELECT SUM(cuotas_pagar) / 12 AS años,
       SUM(cuotas_pagar) % 12 AS meses
FROM finanzas_personales;


-- 6 Si cobro todo lo que me deben y lo uso para pagar mi deuda:
--    ¿Cuánto queda de deuda? ¿Cuánto debo pagar mensualmente en las cuotas acordadas?
SELECT
    SUM(le_debo) - SUM(me_debe)                              AS nueva_deuda,
    (SUM(le_debo) - SUM(me_debe)) / SUM(cuotas_pagar)        AS valor_cuota
FROM finanzas_personales;


-- 7 Insertar nuevo registro: le debo 50.000 a mi pareja, acordamos pagarlo en 1 cuota
INSERT INTO finanzas_personales (nombre, me_debe, cuotas_cobrar, le_debo, cuotas_pagar)
VALUES ('pareja', 0, 0, 50000, 1);

SELECT * FROM finanzas_personales;


-- 8 ¿Cuánto tendré que pagar este mes en total (suma de cuotas mensuales de cada deuda)?
SELECT SUM(le_debo / cuotas_pagar) AS cuota_mes
FROM finanzas_personales
WHERE cuotas_pagar > 0;


-- 9 La señora del almacén de la esquina me permitió pagar en 13 cuotas en vez de 2
UPDATE finanzas_personales
SET cuotas_pagar = 13
WHERE nombre = 'almacén esquina';

SELECT * FROM finanzas_personales;


-- 10 ¿Cuánto tendré que pagar este mes ahora con el ajuste del almacén?
SELECT SUM(le_debo / cuotas_pagar) AS cuota_mes
FROM finanzas_personales
WHERE cuotas_pagar > 0;


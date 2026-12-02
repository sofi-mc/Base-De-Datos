-- =====================================================================
-- Actividad 3 - Base de datos geografia (MySQL / MariaDB)
-- Grupo 08
-- Integrantes: Foronda Sanchez Juan Pablo
--              Mena Clarete Ana Sofia,
--              Torres Cortes Valery Nikolle
-- =====================================================================


-- =====================================================================
-- PREGUNTA 1. Tipos de división administrativa existentes
-- Se muestran los diferentes tipos sin repetirlos.

SELECT DISTINCT tipo
FROM departamento
ORDER BY tipo;


-- =====================================================================
-- PREGUNTA 2. Ciudades de Colombia que comienzan por la letra B
-- Se muestra el nombre de la ciudad, el departamento y el país.

SELECT
    ciudad.nombre AS ciudad,
    departamento.nombre AS departamento,
    pais.nombre AS pais
FROM ciudad
INNER JOIN departamento
    ON ciudad.id_departamento = departamento.id_departamento
INNER JOIN pais
    ON departamento.id_pais = pais.id_pais
WHERE pais.nombre = 'Colombia'
  AND ciudad.nombre LIKE 'B%'
ORDER BY ciudad.nombre;


-- =====================================================================
-- PASO COMÚN C1. Agregar población estimada a las ciudades
-- Se agrega un campo para registrar la población en habitantes.
-- Permite valores nulos y números enteros mayores o iguales a cero.

ALTER TABLE ciudad
ADD COLUMN poblacion_estimada INT UNSIGNED NULL;


-- =====================================================================
-- PREGUNTA 3. Divisiones administrativas de América
-- Se muestran las divisiones y sus ciudades que comienzan por San.
-- También aparecen las divisiones que no tienen ciudades coincidentes.
SELECT
    pais.nombre AS pais,
    departamento.nombre AS division_administrativa,
    ciudad.nombre AS ciudad
FROM continente
INNER JOIN pais ON continente.id_continente = pais.id_continente
INNER JOIN departamento ON pais.id_pais = departamento.id_pais
LEFT JOIN ciudad
    ON departamento.id_departamento = ciudad.id_departamento
    AND ciudad.nombre LIKE 'San%'
WHERE continente.nombre = 'América'
ORDER BY pais.nombre, departamento.nombre, ciudad.nombre;


-- =====================================================================
-- PREGUNTA 4. Cantidad de ciudades por división administrativa
-- Se cuentan las ciudades de cada división de Colombia,
-- incluyendo las divisiones que no tienen ciudades registradas.
SELECT
    departamento.nombre AS division_administrativa,
    COUNT(ciudad.id_ciudad) AS cantidad_ciudades
FROM departamento
INNER JOIN pais
    ON departamento.id_pais = pais.id_pais
LEFT JOIN ciudad ON departamento.id_departamento = ciudad.id_departamento
WHERE pais.nombre = 'Colombia'
GROUP BY departamento.id_departamento, departamento.nombre
ORDER BY departamento.nombre;


-- =====================================================================
-- PREPARACIÓN COMÚN
-- =====================================================================


-- ---------------------------------------------------------------------
-- PASO C2. Agregar superficie en kilómetros cuadrados
-- Se agrega un campo decimal que permite valores nulos.
-- Cuando se registra una superficie, esta debe ser mayor que cero.

ALTER TABLE ciudad
  ADD COLUMN superficie_km2 DECIMAL(10,2) NULL,
  ADD CONSTRAINT chk_ciudad_superficie
      CHECK (superficie_km2 IS NULL OR superficie_km2 > 0);
-- Despues (comprobacion)
DESCRIBE ciudad;

-- ---------------------------------------------------------------------
-- PASO C3. Agregar estado de actividad de las ciudades
-- Se agrega un campo que indica si la ciudad esta activa (1)
-- o inactiva (0). Por defecto, todas quedan activas.

ALTER TABLE ciudad
  ADD COLUMN activo TINYINT(1) NOT NULL DEFAULT 1,
  ADD CONSTRAINT chk_ciudad_activo CHECK (activo IN (0, 1));

-- Despues (comprobacion): todos deben quedar con activo = 1
DESCRIBE ciudad;
SELECT activo, COUNT(*) AS total FROM ciudad GROUP BY activo;


-- ---------------------------------------------------------------------
-- PASO C4. Agregar año de referencia
-- Se agrega un campo para registrar el año de las estimaciones.
-- Permite dejar el dato vacío cuando se desconoce.

ALTER TABLE ciudad
  ADD COLUMN anio_referencia SMALLINT UNSIGNED NULL;

-- Despues (comprobacion)
DESCRIBE ciudad;
SHOW COLUMNS FROM ciudad LIKE 'anio_referencia';


-- ---------------------------------------------------------------------
-- PASO C5: Modificar longitud del nombre de las ciudades
-- Se amplía el campo nombre para permitir hasta 200 caracteres,
-- conservando la restricción de que no puede quedar vacío.

-- Antes
SHOW COLUMNS FROM ciudad LIKE 'nombre';

ALTER TABLE ciudad
  MODIFY COLUMN nombre VARCHAR(200) NOT NULL;

-- Despues (comprobacion): VARCHAR(200), NOT NULL, y el indice unico se conserva
DESCRIBE ciudad;
SHOW COLUMNS FROM ciudad LIKE 'nombre';
SHOW INDEX FROM ciudad;


-- ---------------------------------------------------------------------
-- PASO C6: Crear y eliminar una columna temporal
-- Se agrega una columna de observaciones a departamento
-- y posteriormente se elimina, comprobando que los datos se conservan.

-- Antes
SELECT COUNT(*) AS departamentos_antes FROM departamento;

-- (Parte 1: Agregar columna temporal)
ALTER TABLE departamento
  ADD COLUMN observaciones VARCHAR(250) NULL;

-- Comprobacion: la columna existe
SHOW COLUMNS FROM departamento LIKE 'observaciones';

-- (Parte 2: eliminar columna temporal)
ALTER TABLE departamento
  DROP COLUMN observaciones;

-- Despues (comprobacion): la columna ya no existe y no se perdieron datos
SHOW COLUMNS FROM departamento LIKE 'observaciones';   -- Empty set
SELECT COUNT(*) AS departamentos_despues FROM departamento;
DESCRIBE departamento;



-- =====================================================================
-- PASO COMÚN C7: Actualizar población y superficie de diez ciudades
-- Se registran los datos de población y superficie indicados en la guía.
-- Todas las ciudades actualizadas tendrán el año de referencia 2026.
-- No se modifican las demás ciudades.

-- Antes (las 10 ciudades deben tener NULL en población, superficie y año)
SELECT codigo_divipola, nombre, poblacion_estimada, superficie_km2, anio_referencia
FROM ciudad
WHERE codigo_divipola IN ('05001','05088','76001','76109','76520',
                          '76834','27001','19001','52001','52356')
ORDER BY codigo_divipola;

--Actualizar las diez ciudades
UPDATE ciudad SET poblacion_estimada = 2500000, superficie_km2 =  380.00, anio_referencia = 2026 WHERE codigo_divipola = '05001'; -- Medellín
UPDATE ciudad SET poblacion_estimada =  550000, superficie_km2 =  150.00, anio_referencia = 2026 WHERE codigo_divipola = '05088'; -- Bello
UPDATE ciudad SET poblacion_estimada = 2200000, superficie_km2 =  560.00, anio_referencia = 2026 WHERE codigo_divipola = '76001'; -- Cali
UPDATE ciudad SET poblacion_estimada =  310000, superficie_km2 = 6078.00, anio_referencia = 2026 WHERE codigo_divipola = '76109'; -- Buenaventura
UPDATE ciudad SET poblacion_estimada =  350000, superficie_km2 = 1160.00, anio_referencia = 2026 WHERE codigo_divipola = '76520'; -- Palmira
UPDATE ciudad SET poblacion_estimada =  210000, superficie_km2 =  910.00, anio_referencia = 2026 WHERE codigo_divipola = '76834'; -- Tuluá
UPDATE ciudad SET poblacion_estimada =  130000, superficie_km2 = 3300.00, anio_referencia = 2026 WHERE codigo_divipola = '27001'; -- Quibdó
UPDATE ciudad SET poblacion_estimada =  320000, superficie_km2 =  512.00, anio_referencia = 2026 WHERE codigo_divipola = '19001'; -- Popayán
UPDATE ciudad SET poblacion_estimada =  400000, superficie_km2 = 1100.00, anio_referencia = 2026 WHERE codigo_divipola = '52001'; -- Pasto
UPDATE ciudad SET poblacion_estimada =  115000, superficie_km2 = 1700.00, anio_referencia = 2026 WHERE codigo_divipola = '52356'; -- Ipiales

-- Comprobacion 
SELECT codigo_divipola, nombre, poblacion_estimada, superficie_km2, anio_referencia
FROM ciudad
WHERE codigo_divipola IN ('05001','05088','76001','76109','76520',
                          '76834','27001','19001','52001','52356')
ORDER BY codigo_divipola;
SELECT COUNT(*) AS ciudades_con_poblacion FROM ciudad WHERE poblacion_estimada IS NOT NULL; -- debe dar 10
SELECT COUNT(*) AS ciudades_sin_poblacion FROM ciudad WHERE poblacion_estimada IS NULL;     -- las demas, sin tocar



-- =====================================================================
-- PASO COMÚN C8: Agregar una división administrativa ficticia
-- Se registra la Zona de Pruebas en Colombia, con código CO-ZPR,
-- sin código local y con tipo Zona experimental.

-- Antes
SELECT COUNT(*) AS divisiones_antes FROM departamento;
SELECT * FROM departamento WHERE codigo_iso3166_2 = 'CO-ZPR';   -- Empty set

-- 
INSERT INTO departamento (id_pais, codigo_iso3166_2, codigo_local, nombre, tipo)
VALUES ((SELECT id_pais FROM pais WHERE codigo_iso2 = 'CO'),
        'CO-ZPR', NULL, 'Zona de Pruebas', 'Zona experimental');

-- Comprobacion
SELECT COUNT(*) AS divisiones_despues FROM departamento;
SELECT d.*, p.nombre AS pais
FROM departamento d
JOIN pais p ON p.id_pais = d.id_pais
WHERE d.codigo_iso3166_2 = 'CO-ZPR';



-- =====================================================================
-- PASO COMÚN C9: Agregar dos ciudades ficticias
-- Se registran Puerto Laboratorio y Villa Ensayo dentro de la
-- Zona de Pruebas, con sus poblaciones, superficies y año 2026.
-- Ambas quedan sin código DIVIPOLA.

-- Antes
SELECT COUNT(*) AS ciudades_antes FROM ciudad;

--
INSERT INTO ciudad (id_departamento, codigo_divipola, nombre,
                    poblacion_estimada, superficie_km2, anio_referencia)
VALUES
  ((SELECT id_departamento FROM departamento WHERE codigo_iso3166_2 = 'CO-ZPR'),
   NULL, 'Puerto Laboratorio', 12000, 40.00, 2026),
  ((SELECT id_departamento FROM departamento WHERE codigo_iso3166_2 = 'CO-ZPR'),
   NULL, 'Villa Ensayo',        8000, 25.00, 2026);

-- Comprobacion
SELECT COUNT(*) AS ciudades_despues FROM ciudad;
SELECT c.id_ciudad, c.codigo_divipola, c.nombre, d.nombre AS division,
       c.poblacion_estimada, c.superficie_km2, c.activo, c.anio_referencia
FROM ciudad c
JOIN departamento d ON d.id_departamento = c.id_departamento
WHERE d.codigo_iso3166_2 = 'CO-ZPR';


-- =====================================================================
-- CONSULTAS DE ANALISIS (5 y 6)
-- =====================================================================

-- =====================================================================
-- PREGUNTA 5. Densidad poblacional por departamento
-- Se calcula utilizando la población y superficie acumuladas
-- de las ciudades que tienen ambos datos registrados.
-- El resultado se expresa en habitantes por kilómetro cuadrado.

SELECT d.nombre AS departamento,
       COUNT(*) AS ciudades_con_ambos_datos,
       SUM(c.poblacion_estimada) AS poblacion_acumulada,
       SUM(c.superficie_km2) AS superficie_acumulada_km2,
       ROUND(SUM(c.poblacion_estimada) / SUM(c.superficie_km2), 2) AS densidad_hab_por_km2
FROM ciudad c
JOIN departamento d ON d.id_departamento = c.id_departamento
WHERE c.poblacion_estimada IS NOT NULL
  AND c.superficie_km2 IS NOT NULL
GROUP BY d.id_departamento, d.nombre
ORDER BY densidad_hab_por_km2 DESC;


-- =====================================================================
-- PREGUNTA 6. Ciudades con población superior al promedio
-- Se identifican las ciudades cuya población supera el promedio
-- de las ciudades con población conocida de su propio departamento.
-- Se muestra también el promedio correspondiente.

SELECT c.nombre AS ciudad,
       d.nombre AS departamento,
       c.poblacion_estimada,
       ROUND(prom.promedio, 2) AS promedio_del_departamento
FROM ciudad c
JOIN departamento d ON d.id_departamento = c.id_departamento
JOIN (SELECT id_departamento, AVG(poblacion_estimada) AS promedio
      FROM ciudad
      WHERE poblacion_estimada IS NOT NULL
      GROUP BY id_departamento) prom
  ON prom.id_departamento = c.id_departamento
WHERE c.poblacion_estimada > prom.promedio
ORDER BY d.nombre, c.poblacion_estimada DESC;


-- =====================================================================
-- OPERACIONES DE MANTENIMIENTO (7 y 8)
-- =====================================================================

-- =====================================================================
-- PREGUNTA 7. Incrementar la población de las ciudades del Valle del Cauca
-- Se aumenta en un 5 % la población de las ciudades que tienen
-- una estimación conocida y se redondea al habitante más cercano.

-- Antes
SELECT c.id_ciudad, c.nombre, c.poblacion_estimada
FROM ciudad c
JOIN departamento d ON d.id_departamento = c.id_departamento
WHERE d.codigo_iso3166_2 = 'CO-VAC'
ORDER BY c.nombre;

--
UPDATE ciudad
SET poblacion_estimada = ROUND(poblacion_estimada * 1.05)
WHERE id_departamento = (SELECT id_departamento
                         FROM departamento
                         WHERE codigo_iso3166_2 = 'CO-VAC')
  AND poblacion_estimada IS NOT NULL;

-- Despues (comprobacion)
SELECT c.id_ciudad, c.nombre, c.poblacion_estimada
FROM ciudad c
JOIN departamento d ON d.id_departamento = c.id_departamento
WHERE d.codigo_iso3166_2 = 'CO-VAC'
ORDER BY c.nombre;



-- =====================================================================
-- PREGUNTA 8. Eliminar temporalmente ciudades en una copia desechable
-- Se eliminan las ciudades de Colombia que comienzan por San
-- y cuya población es desconocida. Después se restaura la copia.

-- 8.1 Copia desechable (solo las tablas necesarias)
DROP DATABASE IF EXISTS geografia_copia;
CREATE DATABASE geografia_copia CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

CREATE TABLE geografia_copia.pais         LIKE geografia.pais;
INSERT INTO  geografia_copia.pais         SELECT * FROM geografia.pais;
CREATE TABLE geografia_copia.departamento LIKE geografia.departamento;
INSERT INTO  geografia_copia.departamento SELECT * FROM geografia.departamento;
CREATE TABLE geografia_copia.ciudad       LIKE geografia.ciudad;
INSERT INTO  geografia_copia.ciudad       SELECT * FROM geografia.ciudad;

USE geografia_copia;

-- 8.2 Estado antes del borrado
SELECT COUNT(*) AS ciudades_antes FROM ciudad;

-- 8.3 Documentar los registros afectados (queda respaldo en ciudades_afectadas)
CREATE TABLE ciudades_afectadas AS
SELECT c.*
FROM ciudad c
JOIN departamento d ON d.id_departamento = c.id_departamento
JOIN pais p         ON p.id_pais = d.id_pais
WHERE p.codigo_iso2 = 'CO'
  AND c.nombre LIKE 'San%'
  AND c.poblacion_estimada IS NULL;

SELECT a.id_ciudad, a.codigo_divipola, a.nombre, d.nombre AS departamento,
       a.poblacion_estimada
FROM ciudades_afectadas a
JOIN departamento d ON d.id_departamento = a.id_departamento
ORDER BY a.nombre;
SELECT COUNT(*) AS registros_afectados FROM ciudades_afectadas;

-- 8.4 Borrado en la copia
DELETE FROM ciudad
WHERE id_ciudad IN (SELECT id_ciudad FROM ciudades_afectadas);

-- Comprobacion despues del borrado
SELECT COUNT(*) AS ciudades_despues_del_borrado FROM ciudad;
SELECT COUNT(*) AS afectadas_que_siguen_en_ciudad
FROM ciudad
WHERE id_ciudad IN (SELECT id_ciudad FROM ciudades_afectadas);   -- debe dar 0

-- 8.5 Restaurar la copia a su estado anterior
INSERT INTO ciudad SELECT * FROM ciudades_afectadas;

-- Comprobacion de la restauracion
SELECT COUNT(*) AS ciudades_restauradas FROM ciudad;   -- igual a ciudades_antes
SELECT COUNT(*) AS filas_distintas_frente_al_original
FROM geografia.ciudad o
LEFT JOIN geografia_copia.ciudad k ON k.id_ciudad = o.id_ciudad
WHERE k.id_ciudad IS NULL
   OR NOT (k.id_departamento     <=> o.id_departamento
       AND k.codigo_divipola     <=> o.codigo_divipola
       AND k.nombre              <=> o.nombre
       AND k.poblacion_estimada  <=> o.poblacion_estimada
       AND k.superficie_km2      <=> o.superficie_km2
       AND k.activo              <=> o.activo
       AND k.anio_referencia     <=> o.anio_referencia);     -- debe dar 0


-- 8.6 Volver a la base de trabajo (la copia es desechable)
USE geografia;
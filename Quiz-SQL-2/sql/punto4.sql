-- Punto 4: Limpieza de Datos y Análisis por Departamento
-- Basado en el manuscrito de Julian Steven Duarte Gomez

-- 1. Código que arregla el error del código 5 (Valores NULL y Vacíos)
UPDATE tic_2023
SET actividad_codigo = 5
WHERE actividad_codigo IS NULL;

UPDATE tic_2023
SET actividad_codigo = 5
WHERE actividad_codigo = '';

-- 2. Análisis por Departamento con HAVING y ORDER BY
SELECT 
    substr(sede_codigo, 1, 2) AS codigo_departamento,
    count(DISTINCT sede_codigo) AS cantidad_sedes_unicas
FROM tic_2023
WHERE actividad_codigo = 5
GROUP BY substr(sede_codigo, 1, 2)
HAVING count(DISTINCT sede_codigo) > 500
ORDER BY cantidad_sedes_unicas DESC;

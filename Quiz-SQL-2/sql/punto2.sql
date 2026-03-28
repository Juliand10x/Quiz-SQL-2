-- Punto 2: Selección y Limpieza con Alias y Ordenamiento (tic_2022)
-- Autor: Julian Steven Duarte Gomez

SELECT 
    sede_codigo AS codigo_sede,
    periodo_anio AS anio_reporte,
    actividad_id AS cod_actividad,
    actividad_nombre AS nombre_actividad
FROM tic_2022
ORDER BY sede_codigo ASC
LIMIT 50;

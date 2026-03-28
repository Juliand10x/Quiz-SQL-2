-- Punto 3: Creación de Tabla Resumen de Sedes
-- Basado en el manuscrito de Julian Steven Duarte Gomez

CREATE TABLE tic_sedes_resumen (
    resumen_id INTEGER PRIMARY KEY AUTOINCREMENT,
    sede_codigo INTEGER,
    anio INTEGER,
    total_actividades BOOLEAN, -- Nota: Manuscrito indica BOOLEAN
    tiene_internet BOOLEAN,
    fecha_carga DATETIME,
    UNIQUE (sede_codigo, anio)
);

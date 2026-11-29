-- Evidencia 2 · Ejercicio 6 · Sprint 1 contra Sprint 2.
-- Tablas: `tablero` (fotografía del Sprint 1) y `tablero_s2` (fotografía del Sprint 2).
-- Para ver sus columnas corre primero:
--     python metricas/cargar_tablero.py metricas/tablero.tsv metricas/tablero_s2.tsv
-- Termina cada consulta con punto y coma (;). Las líneas que empiezan con -- son comentarios.

-- a) Puntos comprometidos y entregados de cada sprint, en una sola consulta
--    Pista: SELECT 'Sprint 1' AS sprint, ... FROM tablero WHERE ...  UNION ALL  SELECT 'Sprint 2', ... FROM tablero_s2 WHERE ...


-- b) Velocidad del periodo de cada sprint y del periodo completo (entregados ÷ comprometidos)
--    Cuidado con la división entera: multiplica por 1.0


-- c) Tiempo de ciclo promedio (días de inicio a terminado) de cada sprint
--    Pista: julianday(terminado) - julianday(inicio)


-- d) Historias que pasaron del Sprint 1 al Sprint 2
--    Pista: JOIN de tablero y tablero_s2 por titulo


-- e) Puntos que quedan sin liberar en el backlog y sprints que faltan con tu velocidad del Sprint 2


-- Evidencia 2 · Ejercicio 6
-- Sprint 1 contra Sprint 2
-- Barbería Filo

-- a) Puntos comprometidos y entregados

SELECT
    'Sprint 1' AS sprint,
    SUM(puntos) AS comprometidos,
    SUM(CASE WHEN estado = 'Liberación'
        THEN puntos ELSE 0 END) AS entregados
FROM tablero
WHERE sprint = 'Sprint1'

UNION ALL

SELECT
    'Sprint 2',
    SUM(puntos),
    SUM(CASE WHEN estado = 'Liberación'
        THEN puntos ELSE 0 END)
FROM tablero_s2
WHERE sprint = 'Sprint2';


-- b) Velocidad de cada sprint y del periodo completo

WITH metricas AS (
    SELECT
        'Sprint 1' AS sprint,
        SUM(puntos) AS comprometidos,
        SUM(CASE WHEN estado = 'Liberación'
            THEN puntos ELSE 0 END) AS entregados
    FROM tablero
    WHERE sprint = 'Sprint1'

    UNION ALL

    SELECT
        'Sprint 2',
        SUM(puntos),
        SUM(CASE WHEN estado = 'Liberación'
            THEN puntos ELSE 0 END)
    FROM tablero_s2
    WHERE sprint = 'Sprint2'
)

SELECT
    sprint,
    comprometidos,
    entregados,
    ROUND(100.0 * entregados /
        NULLIF(comprometidos, 0), 2) AS cumplimiento_pct
FROM metricas

UNION ALL

SELECT
    'Periodo completo',
    SUM(comprometidos),
    SUM(entregados),
    ROUND(100.0 * SUM(entregados) /
        NULLIF(SUM(comprometidos), 0), 2)
FROM metricas;


-- c) Tiempo de ciclo promedio en días

SELECT
    'Sprint 1' AS sprint,
    COUNT(*) AS historias_entregadas,
    ROUND(AVG(julianday(terminado) -
        julianday(inicio)), 2) AS promedio_dias
FROM tablero
WHERE sprint = 'Sprint1'
    AND estado = 'Liberación'
    AND inicio IS NOT NULL
    AND terminado IS NOT NULL

UNION ALL

SELECT
    'Sprint 2',
    COUNT(*),
    ROUND(AVG(julianday(terminado) -
        julianday(inicio)), 2)
FROM tablero_s2
WHERE sprint = 'Sprint2'
    AND estado = 'Liberación'
    AND inicio IS NOT NULL
    AND terminado IS NOT NULL;


-- d) Historias trasladadas del Sprint 1 al Sprint 2

SELECT
    s1.titulo,
    s1.puntos,
    s1.estado AS estado_anterior,
    s2.estado AS estado_actual,
    s1.sprint AS sprint_anterior,
    s2.sprint AS sprint_actual
FROM tablero AS s1
JOIN tablero_s2 AS s2
    ON s1.titulo = s2.titulo
WHERE s1.sprint = 'Sprint1'
    AND s1.estado <> 'Liberación'
    AND s2.sprint = 'Sprint2'
ORDER BY s2.puntos DESC;


-- e) Backlog restante y pronóstico de sprints
-- Se excluyen épicas, elementos Wont y elementos liberados.
-- Los elementos sin estimar se reportan por separado.

WITH pendientes AS (
    SELECT
        COALESCE(SUM(puntos), 0) AS puntos_restantes,
        SUM(CASE WHEN puntos IS NULL
            THEN 1 ELSE 0 END) AS sin_estimar
    FROM tablero_s2
    WHERE estado <> 'Liberación'
        AND LOWER(COALESCE(prioridad, '')) <> 'wont'
        AND titulo NOT LIKE 'EPICA:%'
),
velocidad AS (
    SELECT
        COALESCE(SUM(puntos), 0) AS velocidad_s2
    FROM tablero_s2
    WHERE sprint = 'Sprint2'
        AND estado = 'Liberación'
)

SELECT
    puntos_restantes,
    sin_estimar,
    velocidad_s2,
    ROUND(1.0 * puntos_restantes /
        NULLIF(velocidad_s2, 0), 2) AS sprints_estimados,
    CASE
        WHEN velocidad_s2 > 0 THEN
            CAST((puntos_restantes + velocidad_s2 - 1)
                / velocidad_s2 AS INTEGER)
        ELSE NULL
    END AS sprints_necesarios
FROM pendientes
CROSS JOIN velocidad;

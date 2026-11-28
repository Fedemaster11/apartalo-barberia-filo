-- Ejercicio 8 · Consultas sobre la fotografía del tablero

-- a) Puntos comprometidos en el Sprint 1
SELECT
    SUM(puntos) AS puntos_comprometidos
FROM tablero
WHERE sprint = 'Sprint1';


-- b) Puntos entregados en el Sprint 1
SELECT
    SUM(puntos) AS puntos_entregados
FROM tablero
WHERE sprint = 'Sprint1'
  AND estado = 'Liberación';


-- c) Porcentaje de cumplimiento
SELECT
    ROUND(
        100.0 *
        SUM(CASE WHEN estado = 'Liberación' THEN puntos ELSE 0 END)
        / SUM(puntos),
        2
    ) AS porcentaje_cumplimiento
FROM tablero
WHERE sprint = 'Sprint1';


-- d) Tiempo de ciclo promedio en días de las historias entregadas
SELECT
    ROUND(
        AVG(julianday(terminado) - julianday(inicio)),
        2
    ) AS tiempo_ciclo_promedio_dias
FROM tablero
WHERE sprint = 'Sprint1'
  AND estado = 'Liberación'
  AND inicio IS NOT NULL
  AND terminado IS NOT NULL;


-- e) Historias con prioridad Must, con sus puntos y estado
SELECT
    titulo,
    puntos,
    estado
FROM tablero
WHERE prioridad = 'Must'
ORDER BY titulo;
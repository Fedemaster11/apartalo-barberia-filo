
# 10. Planeación del Sprint 2 (11 – 23 nov 2026)
> Evidencia 2 · Ejercicio 2 · Temas 4, 7, 13 y 14
> 🎩 SM facilita · 🎩 PO presenta · 🎩 desarrollador se compromete

## 10.1 Cierre del Sprint 1 en números

| Dato | Valor |
|---|---:|
| Puntos comprometidos en el Sprint 1 | 17 SP |
| Puntos entregados (mi velocidad real) | 3 SP |
| Porcentaje de cumplimiento | 17.65 % |

**Historias que no terminé y pasan al Sprint 2:**

| Historia | Puntos | Por qué no terminó |
|---|---:|---|
| #5 | 5 | Se implementó el cálculo del precio, pero quedó pendiente su consulta antes de confirmar la reserva. |
| #15 | 3 | Se comprobó el cargo de $0, pero quedó pendiente actualizar el estado de la cita. |
| #17 | 3 | Se comprobó el cargo del 100 %, pero quedó pendiente actualizar el estado de la cita. |
| #7 | 3 | Se implementó el cargo del no-show, pero quedó pendiente identificar el estado de la cita. |
| **Total** | **14** | |

La historia #16 fue aceptada en el Sprint 1 y permanece en Liberación. El cambio solicitado posteriormente por el cliente se registra mediante la nueva historia #22.

## 10.2 Carga máxima actualizada

- Las dos últimas velocidades de referencia de mi variante: 18 y 16 SP.
- Mi velocidad real del Sprint 1: 3 SP.
- Velocidad promedio: (18 + 16 + 3) / 3 = 12.33 SP.
- Carga máxima actualizada: 12.33 / 2 = 6.17 SP.
- Carga máxima en la Evidencia 1: 8 SP.
- Carga máxima ahora: 6.17 SP.

¿Qué cambia?

La carga máxima disminuye porque ahora contamos con información real sobre el desempeño del equipo. Las historias de 8 puntos o más deben dividirse. Las historias seleccionadas para el Sprint 2 tienen entre 3 y 5 puntos y cumplen individualmente con la carga máxima.

## 10.3 Objetivo y compromiso

**Objetivo del sprint:**

Adaptar la regla de cancelación al nuevo porcentaje solicitado por Don Rogelio, implementar las restricciones de agenda de R3, comprobar un requisito no funcional adicional y continuar las historias pendientes del Sprint 1.

| Historia | Tipo | Puntos | Horas de sus tareas |
|---|---|---:|---:|
| #22 | Cambio del cliente | 3 | 1.50 |
| #8 | R3: una cita por cliente al día | 5 | 1.75 |
| #9 | R3: máximo tres citas por horario | 5 | 1.50 |
| #19 | RNF: escalabilidad | 3 | 1.50 |
| #5 | Pendiente del Sprint 1 | 5 | 1.25 |
| #15 | Pendiente del Sprint 1 | 3 | 1.25 |
| #17 | Pendiente del Sprint 1 | 3 | 0.75 |
| #7 | Pendiente del Sprint 1 | 3 | 1.25 |
| **Total propuesto** | | **30** | **10.75** |

Las tareas individuales y sus horas estimadas se encuentran dentro de los issues correspondientes en GitHub.

El alcance propuesto es considerablemente superior a la velocidad real del Sprint 1. Sin embargo, 14 puntos corresponden a historias parcialmente desarrolladas. El compromiso definitivo debe considerar la capacidad disponible y el riesgo de no completar todos los criterios de aceptación.

## 10.4 Capacidad (como la pestaña Capacity de TFS)

| Actividad | Horas por día | Días hábiles | Días libres | Capacidad (h) | Trabajo asignado (h) | ¿Verde o rojo? |
|---|---:|---:|---:|---:|---:|---|
| Desarrollo | Pendiente | 9 | Pendiente | Pendiente | 3.50 | Pendiente |
| Pruebas | Pendiente | 9 | Pendiente | Pendiente | 5.00 | Pendiente |
| Documentación | Pendiente | 9 | Pendiente | Pendiente | 2.25 | Pendiente |
| **Total** | | | | | **10.75** | |

La capacidad se determinará según la disponibilidad real. Las horas de las tareas representan estimaciones y no horas efectivamente trabajadas.

## 10.5 La retrospectiva del Sprint 1, aplicada

| Acción de la retrospectiva del Sprint 1 | Aplicación prevista en este sprint | Dónde se ve |
|---|---|---|
| Dividir las historias que mezclen cálculo, interfaz y actualización de estado. | Separar las tareas relacionadas con los cálculos, las validaciones de agenda y los estados de las citas. | Issues #8, #9, #15, #17 y #22. |
| Agregar pruebas para los estados de las citas y continuar utilizando TDD para cubrir valores límite. | Implementar pruebas de estados, actualizar las pruebas de R2 y desarrollar R3 mediante ciclos ROJO y VERDE. | features/cancelacion.feature y docs/11_tdd_sprint2.md. |

La aplicación efectiva de estas acciones se verificará durante el desarrollo y la revisión del Sprint 2.

## 10.6 Pronóstico (Figura 7 del Tema 14)

Velocidad con la que pronostico: 3 SP por sprint.

La velocidad real del Sprint 1 es inferior al tamaño de algunas historias restantes. Por ello, será necesario refinar las historias de 5 puntos antes de poder realizar un pronóstico completo mediante líneas de corte.

La historia original #6 no debe contabilizarse nuevamente, porque fue dividida en las historias #15, #16 y #17. Las épicas tampoco se contabilizan como historias independientes.

Pendiente: confirmar el orden del backlog restante, refinar las historias que superan los 3 puntos y establecer las líneas de corte.

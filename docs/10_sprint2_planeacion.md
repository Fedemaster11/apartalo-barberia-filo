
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
| Desarrollo | 0.50 | 9 | 0 | 4.50 | 3.50 | Verde |
| Pruebas | 0.75 | 9 | 0 | 6.75 | 5.00 | Verde |
| Documentación | 0.25 | 9 | 0 | 2.25 | 2.25 | Verde |
| **Total** | **1.50** | **9** | **0** | **13.50** | **10.75** | **Verde** |

Fórmula:

Capacidad = horas por día × (días hábiles − días libres).

### Capacidad disponible después de asignar las tareas

| Actividad | Capacidad | Trabajo asignado | Margen |
|---|---:|---:|---:|
| Desarrollo | 4.50 | 3.50 | 1.00 |
| Pruebas | 6.75 | 5.00 | 1.75 |
| Documentación | 2.25 | 2.25 | 0.00 |
| **Total** | **13.50** | **10.75** | **2.75** |

La capacidad estimada permite cubrir las tareas propuestas y deja un margen de 2.75 horas.

Las cifras corresponden al supuesto de planeación utilizado en el burndown: 1.5 horas por día hábil y ningún día libre programado. No representan un registro de horas efectivamente trabajadas.

Aunque todas las actividades aparecen en verde, la documentación utiliza el 100 % de su capacidad y el compromiso de 30 SP supera considerablemente la velocidad real del Sprint 1.

Como PO, prioricé el cambio solicitado por el cliente y las restricciones de R3. Como SM, identifiqué el riesgo de no completar las historias trasladadas.

Finalmente, se aceptaron 13 de los 30 puntos comprometidos, lo que demuestra que disponer de suficiente capacidad estimada en horas no garantiza que todas las historias cumplan sus criterios de aceptación.

## 10.5 La retrospectiva del Sprint 1, aplicada

| Acción de la retrospectiva del Sprint 1 | Qué hice en este sprint | Evidencia | Resultado |
|---|---|---|---|
| Dividir las historias que mezclen cálculo, interfaz y actualización de estado en historias independientes y más pequeñas. | Registré el cambio del porcentaje de cancelación como una historia independiente (#22) y desarrollé R3 mediante dos historias separadas (#8 y #9). | [Historia #22](https://github.com/Fedemaster11/apartalo-barberia-filo/issues/22), [Historia #8](https://github.com/Fedemaster11/apartalo-barberia-filo/issues/8), [Historia #9](https://github.com/Fedemaster11/apartalo-barberia-filo/issues/9). | Parcialmente cumplida. |
| Agregar pruebas para los estados de las citas y continuar utilizando TDD para cubrir los valores límite desde el inicio. | Actualicé las pruebas de R2, realicé dos ciclos ROJO–VERDE para R3 y agregué nueve escenarios de aceptación parametrizados. | [Commit ROJO R2](https://github.com/Fedemaster11/apartalo-barberia-filo/commit/5ae6d78), [Commit VERDE R2](https://github.com/Fedemaster11/apartalo-barberia-filo/commit/f95ec7e), [Pruebas de aceptación R3](https://github.com/Fedemaster11/apartalo-barberia-filo/commit/95edf89). | Parcialmente cumplida. |

Las acciones ayudaron a separar las reglas de negocio y mejorar la cobertura de pruebas.

Sin embargo, todavía falta completar las pruebas relacionadas con la actualización del estado de las citas canceladas y no-show.

La suite final alcanzó 51 pruebas aprobadas y se comprobaron los cinco caminos de salida de R3.

Los resultados completos se encuentran en [TDD del Sprint 2](11_tdd_sprint2.md).

## 10.6 Pronóstico (Figura 7 del Tema 14)

**Velocidad con la que pronostico:** 3 SP por sprint.

Esta velocidad corresponde a los puntos realmente entregados en el Sprint 1.

Para realizar el pronóstico, considero las historias restantes después de seleccionar el compromiso del Sprint 2.

### Backlog restante al planear el Sprint 2

| Historia | Prioridad | Puntos |
|---|---|---:|
| #1 — Reservar un corte de pelo | Must | 3 |
| #2 — Reservar servicio de barba | Must | 3 |
| #3 — Reservar corte y barba juntos | Must | 5 |
| #4 — Aplicar descuento a cliente frecuente | Must | 5 |
| #18 — Mostrar desglose del precio | Must | 3 |
| #10 — Consultar horarios disponibles | Should | 5 |
| #11 — Registrar una cita completada | Should | 3 |
| #12 — Consultar agenda del día | Could | Sin estimar |
| #21 — Integración continua | Por definir | Sin estimar |
| **Total estimado** | | **27 SP** |

No se incluyen las historias comprometidas para el Sprint 2, la historia original #6 que fue dividida ni las épicas #13 y #14 con prioridad Wont.

### Refinamiento necesario

Como la velocidad real es de 3 SP, una historia de 5 SP no cabe completa dentro de un sprint pronosticado.

Propongo la siguiente división para realizar el cálculo:

| Historia original | Primera subhistoria | Segunda subhistoria | Total |
|---|---|---|---:|
| #3 | Seleccionar servicio combinado (3 SP) | Confirmar reserva combinada (2 SP) | 5 |
| #4 | Verificar elegibilidad del cliente frecuente (3 SP) | Aplicar el descuento a la reserva (2 SP) | 5 |
| #10 | Consultar horarios disponibles (3 SP) | Filtrar horarios sin capacidad (2 SP) | 5 |

Las divisiones son propuestas de refinamiento para el pronóstico. No representan issues nuevos ya creados ni trabajo realizado.

### Pronóstico mediante líneas de corte

Dentro de cada prioridad, utilizo el orden de historias mostrado en la tabla anterior como orden propuesto por el PO.

| Sprint futuro | Historias seleccionadas | Puntos | Capacidad restante |
|---|---|---:|---:|
| Sprint 3 | #1 | 3 | 0 |
| Sprint 4 | #2 | 3 | 0 |
| Sprint 5 | #3-A | 3 | 0 |
| Sprint 6 | #3-B | 2 | 1 |
| Sprint 7 | #4-A | 3 | 0 |
| Sprint 8 | #4-B | 2 | 1 |
| Sprint 9 | #18 | 3 | 0 |
| Sprint 10 | #10-A | 3 | 0 |
| Sprint 11 | #10-B | 2 | 1 |
| Sprint 12 | #11 | 3 | 0 |
| **Total** | | **27** | **3** |

Cada fila representa una línea de corte: cuando la siguiente historia no cabe dentro de los 3 puntos disponibles, comienza un nuevo sprint.

Aunque matemáticamente 27 / 3 = 9 sprints, respetar el orden de prioridad y el tamaño de las historias produce un pronóstico de 10 sprints adicionales.

### Elementos sin estimar

Las historias #12 y #21 todavía requieren refinamiento.

Si cada una recibiera una estimación provisional de 3 SP y se colocaran después de las historias anteriores, serían necesarios dos sprints adicionales.

Por lo tanto:

- Pronóstico del trabajo estimado: 10 sprints adicionales.
- Pronóstico incluyendo los dos elementos con estimaciones provisionales: 12 sprints adicionales.

### Interpretación

El pronóstico inicial utiliza la velocidad real del Sprint 1 y supone que las historias seleccionadas para el Sprint 2 se completan.

Al cierre del Sprint 2, la velocidad registrada aumentó a 13 SP, pero quedaron 17 SP del compromiso sin entregar.

La consulta SQL del Ejercicio 6 identificó 44 puntos pendientes estimados:

27 SP del backlog restante + 17 SP no entregados = 44 SP.

Con la nueva velocidad:

44 / 13 = 3.38 sprints.

Esto representa un mínimo estimado de cuatro sprints adicionales por volumen de puntos.

El pronóstico debe actualizarse al finalizar cada sprint utilizando la velocidad real, los cambios del backlog y el refinamiento de las historias.

Los resultados del cierre se encuentran en [Cierre de la versión 1.0](14_cierre_v1.md).

# 14. Cierre de la versión 1.0
> Evidencia 2 · Ejercicio 6 · Temas 4 y 11

## Parte A — Métricas: Sprint 1 contra Sprint 2 · 🎩 SM

**Fecha de la segunda fotografía (`metricas/tablero_s2.tsv`):** 29 de noviembre de 2026.

Se conservaron las dos fotografías del tablero. El script cargó 21 registros en `tablero` y 21 en `tablero_s2`. Las cinco consultas se ejecutaron sin errores.

- [Fotografía del Sprint 1](../metricas/tablero.tsv)
- [Fotografía del Sprint 2](../metricas/tablero_s2.tsv)
- [Consultas SQL](../metricas/consultas_s2.sql)

### a) Puntos comprometidos y entregados

| Sprint | Comprometidos (SP) | Entregados (SP) | Pendientes (SP) |
|---|---:|---:|---:|
| Sprint 1 | 17 | 3 | 14 |
| Sprint 2 | 30 | 13 | 17 |

### b) Velocidad del periodo

| Periodo | Operación | Cumplimiento |
|---|---|---:|
| Sprint 1 | 3 / 17 × 100 | 17.65 % |
| Sprint 2 | 13 / 30 × 100 | 43.33 % |
| Periodo completo | (3 + 13) / (17 + 30) × 100 | 34.04 % |

El periodo completo registra 16 puntos entregados de 47 comprometidos. Las historias trasladadas se incluyen en el compromiso de ambos sprints, por lo que 47 representa compromisos acumulados y no puntos únicos del producto.

### c) Tiempo de ciclo promedio

| Sprint | Historias entregadas con fechas | Promedio (días) |
|---|---:|---:|
| Sprint 1 | 1 | 1.00 |
| Sprint 2 | 3 | 7.67 |

El tiempo de ciclo se calculó mediante la diferencia entre las fechas de Inicio y Terminado registradas en GitHub Projects. El valor de 7.67 días corresponde a los campos del tablero; no equivale al tiempo efectivo de programación. Los commits de R2 y R3 están fechados el 29 de noviembre. La fecha real de inicio de cada historia no se ha verificado de manera independiente.

La fotografía del Sprint 2 corresponde al cierre tardío del 29 de noviembre, no al estado exacto del 23 de noviembre, fecha de cierre originalmente establecida.

### d) Historias trasladadas del Sprint 1 al Sprint 2

| Historia | Puntos | Estado Sprint 1 | Estado Sprint 2 |
|---|---:|---|---|
| [#5](https://github.com/Fedemaster11/apartalo-barberia-filo/issues/5) — Ver total antes de confirmar | 5 | Pruebas | Pruebas |
| [#15](https://github.com/Fedemaster11/apartalo-barberia-filo/issues/15) — Cancelar con 24 horas o más | 3 | Pruebas Listo | Pruebas Listo |
| [#7](https://github.com/Fedemaster11/apartalo-barberia-filo/issues/7) — Registrar un no-show | 3 | Pruebas Listo | Desarrollo Listo |
| [#17](https://github.com/Fedemaster11/apartalo-barberia-filo/issues/17) — Cancelar con menos de 2 horas | 3 | Desarrollo Listo | Desarrollo Listo |
| **Total** | **14** | | |

Ninguna de las cuatro historias trasladadas llegó a Liberación en esta fotografía. La historia #16 se conserva como entrega del Sprint 1 y el cambio posterior se registra por separado en #22.

### e) Backlog restante y sprints necesarios

| Indicador | Resultado |
|---|---:|
| Puntos restantes estimados | 44 SP |
| Elementos pendientes sin estimar | 2 |
| Velocidad del Sprint 2 | 13 SP |
| Sprints estimados | 3.38 |
| Sprints completos necesarios | 4 |

Operación: 44 / 13 = 3.38; redondeando hacia arriba, al menos 4 sprints para el trabajo estimado, si se mantiene la velocidad observada.

La consulta excluye las épicas, los elementos Wont y los elementos liberados. Los dos elementos sin estimar todavía deben refinarse. La cifra de cuatro sprints es un pronóstico por volumen de puntos, no una garantía de que las historias quepan en cuatro iteraciones respetando prioridades y dependencias.

**Interpretación:**

- **¿Mejoré del Sprint 1 al Sprint 2?** Sí. La velocidad registrada aumentó de 3 a 13 SP, y el cumplimiento pasó de 17.65 % a 43.33 %, una mejora de 25.68 puntos porcentuales. Sin embargo, quedaron pendientes 17 de los 30 puntos comprometidos. La estimación del alcance sigue siendo demasiado optimista. El tiempo de ciclo registrado aumentó de 1.00 a 7.67 días, aunque la comparación está condicionada por las fechas del tablero y el cierre tardío.
- **¿El pronóstico del Ejercicio 2 se parece al de la consulta e)?** No necesariamente. La planeación inicial utilizó 3 SP por sprint y dejó pendiente el refinamiento de las historias de 5 SP para definir líneas de corte. La consulta e) utiliza 13 SP por sprint. Como comparación de sensibilidad sobre el mismo backlog actual, 44 / 3 = 14.67, es decir, al menos 15 sprints frente a 4 con la nueva velocidad. Esto no sustituye el pronóstico por líneas de corte del Ejercicio 2, que debe completarse por separado. Ambos cálculos dependen de la capacidad, el tamaño de las historias y los elementos sin estimar.

## Parte B — Revisión del Sprint 2 · 🎩 PO

La revisión se realiza con el sombrero de PO, como si fuera Don Rogelio, dentro del alcance académico de reglas de negocio en Python y pruebas automatizadas. No representa una aceptación real de un cliente externo ni la liberación de una aplicación de producción.

| Historia | ¿Cumple sus criterios? | ¿Aceptada? | Evidencia |
|---|---|---|---|
| [#22](https://github.com/Fedemaster11/apartalo-barberia-filo/issues/22) — Cargo de cancelación del 30 % (3 SP) | Sí. Con 2 horas o más y menos de 24 se cobra el 30 %. Se mantienen los otros rangos y el no-show. | Sí | [ROJO](https://github.com/Fedemaster11/apartalo-barberia-filo/commit/5ae6d78), [VERDE](https://github.com/Fedemaster11/apartalo-barberia-filo/commit/f95ec7e), [FIT](09_cambio_del_cliente.md). |
| [#8](https://github.com/Fedemaster11/apartalo-barberia-filo/issues/8) — Una cita por cliente al día (5 SP) | Sí, para la función que recibe cantidades de citas previamente contabilizadas. Se rechaza una segunda cita para el mismo cliente. | Sí, en el alcance académico de R3 | [ROJO](https://github.com/Fedemaster11/apartalo-barberia-filo/commit/b5a6e68), [VERDE](https://github.com/Fedemaster11/apartalo-barberia-filo/commit/fbbb8ff), [escenarios](../features/agenda.feature). |
| [#9](https://github.com/Fedemaster11/apartalo-barberia-filo/issues/9) — Tres citas por horario (5 SP) | Sí, para la función de R3. Permite la tercera cita y rechaza una cuarta. No gestiona concurrencia ni persistencia. | Sí, en el alcance académico de R3 | [ROJO](https://github.com/Fedemaster11/apartalo-barberia-filo/commit/6f41665), [VERDE](https://github.com/Fedemaster11/apartalo-barberia-filo/commit/2a727ef), [aceptación](https://github.com/Fedemaster11/apartalo-barberia-filo/commit/95edf89). |
| [#19](https://github.com/Fedemaster11/apartalo-barberia-filo/issues/19) — Escalabilidad (3 SP) | Parcialmente. Se procesaron 40 solicitudes simuladas con 100 % de éxito, pero falta comprobar la carga de un sistema completo. | No | [Prueba RNF](../tests/rnf/test_escalabilidad.py), [commit](https://github.com/Fedemaster11/apartalo-barberia-filo/commit/97b3b03), [resultados](11_tdd_sprint2.md#114-un-requisito-no-funcional-más). |
| [#5](https://github.com/Fedemaster11/apartalo-barberia-filo/issues/5) — Ver total antes de confirmar (5 SP) | Parcialmente. Los cálculos y descuentos funcionan, pero falta demostrar la consulta del total antes de la confirmación. | No | [Pruebas de R1](../tests/aceptacion/test_total_aceptacion.py), [revisión Sprint 1](05_sprint1.md). |
| [#15](https://github.com/Fedemaster11/apartalo-barberia-filo/issues/15) — Cancelación gratuita (3 SP) | Parcialmente. El cargo es cero con 24 horas o más, pero falta registrar el estado cancelada. | No | [Pruebas de R2](../tests/aceptacion/test_cancelacion_aceptacion.py). |
| [#17](https://github.com/Fedemaster11/apartalo-barberia-filo/issues/17) — Cancelación tardía (3 SP) | Parcialmente. Se cobra el 100 % con menos de 2 horas, pero falta registrar el estado cancelada. | No | [Pruebas de R2](../tests/aceptacion/test_cancelacion_aceptacion.py). |
| [#7](https://github.com/Fedemaster11/apartalo-barberia-filo/issues/7) — Registrar no-show (3 SP) | Parcialmente. Se calcula el cargo del 100 %, pero falta registrar el estado no-show. | No | [Pruebas de R2](../tests/aceptacion/test_cancelacion_aceptacion.py). |

**Resultado:** 3 de 8 elementos aceptados, equivalentes a 13 de 30 SP. Los cinco elementos restantes suman 17 SP y se proponen para refinamiento y continuación en el Sprint 3. El resultado coincide con las consultas SQL.

La suite documentada terminó con `51 passed in 0.30s`. La función R3 tiene 5 de 5 caminos de salida comprobados. Véase [TDD del Sprint 2](11_tdd_sprint2.md).

**Reacción hipotética de mi cliente → historia nueva para el Sprint 3:**

> «Me gusta que ahora solo cobremos el 30 % cuando avisan con tiempo. Quiero que antes de confirmar una cancelación el cliente sepa cuánto se le va a cobrar y qué porcentaje se está aplicando».

**Historia propuesta: HU: Consultar el cargo antes de confirmar una cancelación.**

Como cliente de Barbería Filo, quiero consultar el importe y porcentaje de cancelación antes de confirmarla, para decidir con conocimiento del cargo que se aplicará.

Criterios de aceptación:

- Si cancela con 2 horas o más y menos de 24, la consulta devuelve el 30 % del total y el importe correspondiente.
- Si faltan 24 horas o más, devuelve un cargo de $0; si faltan menos de 2 horas, devuelve el 100 %.
- Consultar el cargo no modifica el estado de la cita ni confirma la cancelación.

Prioridad propuesta: Should. Estimación inicial: 3 SP. Iteración propuesta: Sprint 3.

Issue: [#23 — Consultar el cargo antes de confirmar una cancelación](https://github.com/Fedemaster11/apartalo-barberia-filo/issues/23).

## Parte C — Retrospectiva del Sprint 2 · 🎩 SM

**¿Funcionaron las acciones del Sprint 1?**

| Acción anterior | Resultado | Evidencia |
|---|---|---|
| Dividir historias que mezclan cálculo, interfaz y actualización de estado. | Parcialmente. R3 se trabajó mediante dos historias y la modificación del porcentaje se separó en #22. Sin embargo, las historias trasladadas conservan criterios de consulta o estado todavía pendientes. | [Planeación](10_sprint2_planeacion.md), [#8](https://github.com/Fedemaster11/apartalo-barberia-filo/issues/8), [#9](https://github.com/Fedemaster11/apartalo-barberia-filo/issues/9), [#22](https://github.com/Fedemaster11/apartalo-barberia-filo/issues/22). |
| Agregar pruebas para los estados de las citas y continuar con TDD para valores límite. | Parcialmente. Se actualizaron las pruebas de R2, se realizaron dos ciclos ROJO–VERDE de R3 y se cubrieron entradas inválidas. Las pruebas de actualización del estado de las citas continúan pendientes. | [TDD y RNF](11_tdd_sprint2.md). |

**¿Qué salió bien?**

- Se incorporó el cambio del cliente sin eliminar las reglas anteriores que seguían vigentes.
- R3 se implementó mediante dos ciclos TDD y nueve escenarios parametrizados de aceptación.
- Se documentó la prueba de escalabilidad y sus limitaciones; la suite alcanzó 51 pruebas aprobadas.
- Se conservaron las fotografías del tablero y se obtuvieron las cinco métricas mediante SQL.

**¿Qué hay que mejorar?**

- El compromiso de 30 SP resultó excesivo frente a los 13 SP aceptados. Las historias trasladadas del Sprint 1 no se concluyeron.
- El trabajo principal se registró después del periodo original del sprint. El burndown se reconstruyó retrospectivamente y no se realizaron los cinco commits diarios solicitados. Debo registrar el avance durante el sprint, no reconstruirlo al cierre.
- Las fechas del tablero deben corresponder al avance comprobable. También falta distinguir con mayor claridad las pruebas de reglas puras de las pruebas de estado o carga de un sistema completo.

**Acciones para un Sprint 3:**

1. Como PO y SM, limitar el compromiso inicial a un máximo provisional de 13 SP, priorizar historias trasladadas y dividir las que mezclen cálculo con estados o interfaz. Verificar los criterios y la capacidad antes de iniciar, y revisar el alcance si aparecen impedimentos.
2. Como desarrollador, aplicar TDD a la actualización de estados de citas antes de incorporar nuevas funcionalidades. Como SM, actualizar el tablero y el burndown al final de cada día hábil y registrar al menos cinco commits de seguimiento durante el sprint. Revisar ambas acciones en la siguiente retrospectiva.

## Parte D — La versión 1.0 · 🎩 desarrollador

- [CHANGELOG.md](../CHANGELOG.md): pendiente de completar y verificar. Debe registrar v0.1 (entrega de #16 y base técnica de R1/R2) y v1.0 (R3, cambio de R2 y simulación RNF), distinguiendo los elementos aceptados de los pendientes.
- Último resultado documentado: `51 passed in 0.30s`. Debe ejecutarse nuevamente `pytest` antes de etiquetar la versión.
- Tag `v1.0`: pendiente de creación y publicación después de completar la documentación y verificar las pruebas.
- [Página de tags del repositorio](https://github.com/Fedemaster11/apartalo-barberia-filo/tags).

Comandos previstos para liberar la versión, una vez guardados y subidos los cambios finales:

```powershell
python -m pytest
git tag -a v1.0 -m "Versión 1.0: Sprint 2 de Apártalo"
git push origin v1.0
```

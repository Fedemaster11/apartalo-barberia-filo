
# 11. TDD del Sprint 2
> Evidencia 2 · Ejercicio 3 · Temas 8 y 9 · 🎩 desarrollador

## 11.1 Una regresión de verdad

**Commit ROJO** (pruebas con la regla nueva):

- [5ae6d78](https://github.com/Fedemaster11/apartalo-barberia-filo/commit/5ae6d78): ROJO: pruebas con la regla nueva de cancelacion al 30 por ciento.
- [0cacea4](https://github.com/Fedemaster11/apartalo-barberia-filo/commit/0cacea4): ROJO: actualizar prueba unitaria al nuevo cargo.

**Commit VERDE** (código corregido):

- [f95ec7e](https://github.com/Fedemaster11/apartalo-barberia-filo/commit/f95ec7e): VERDE: aplicar cargo de cancelacion del 30 por ciento.

Salida de pytest en ROJO (resumen):

```text
FAILED tests/aceptacion/test_cancelacion_aceptacion.py::test_cargo_por_cancelacion[200-23.99-60] - assert 100.0 == 60
FAILED tests/aceptacion/test_cancelacion_aceptacion.py::test_cargo_por_cancelacion[200-23-60] - assert 100.0 == 60
FAILED tests/aceptacion/test_cancelacion_aceptacion.py::test_cargo_por_cancelacion[200-2.01-60] - assert 100.0 == 60
FAILED tests/aceptacion/test_cancelacion_aceptacion.py::test_cargo_por_cancelacion[200-2-60] - assert 100.0 == 60

4 failed, 24 passed in 0.71s
```

Después de actualizar también la prueba unitaria:

```text
5 failed, 23 passed in 0.71s
```

Resultado después de corregir el código:

```text
28 passed in 0.24s
```

- **¿Cuántas pruebas fallaron y cuáles?**

Inicialmente fallaron cuatro pruebas de aceptación, correspondientes a las cancelaciones con 2, 2.01, 23 y 23.99 horas de anticipación. Después de actualizar la prueba unitaria, fallaron cinco pruebas en total.

- **¿Acerté en mi predicción de la tabla FIT?**

Sí. Los nueve casos coincidieron con mi predicción. Los cuatro casos que debían fallar devolvieron $100 cuando el nuevo resultado esperado era $60.

- **¿El defecto estaba en la prueba o en el código?**

El código era correcto para el requisito anterior, pero dejó de cumplir la nueva regla solicitada por Don Rogelio. Las pruebas actualizadas representan el comportamiento esperado, por lo que fue necesario modificar el código.

- **¿Qué pasaría si "arreglara" la prueba sin hablar con el PO?**

Las pruebas podrían pasar sin satisfacer realmente el requisito del cliente. Esto ocultaría el problema y produciría una falsa sensación de calidad.

## 11.2 R3 con TDD

Función: `reglas.puede_reservar()`

Historias asociadas: #8 y #9.

| Ciclo | Commit ROJO | Commit VERDE | Commit REFACTOR (si hubo) |
|---|---|---|---|
| 1: Una cita por cliente al día | [b5a6e68](https://github.com/Fedemaster11/apartalo-barberia-filo/commit/b5a6e68) | [fbbb8ff](https://github.com/Fedemaster11/apartalo-barberia-filo/commit/fbbb8ff) | No hubo |
| 2: Tres citas por horario y validación de entradas | [6f41665](https://github.com/Fedemaster11/apartalo-barberia-filo/commit/6f41665) | [2a727ef](https://github.com/Fedemaster11/apartalo-barberia-filo/commit/2a727ef) | No hubo |

Resultados de los ciclos TDD:

| Ciclo | ROJO | VERDE |
|---|---|---|
| 1 | 2 failed, 28 passed | 30 passed |
| 2 | 9 failed, 32 passed | 41 passed |

**Decisiones de PO sobre dudas de R3:**

- Cada cliente puede tener como máximo una cita al día.
- Cada horario admite un máximo de tres citas.
- Si existen dos citas en un horario, se permite una tercera.
- Si existen tres citas, no se permite una cuarta.
- El cliente corresponde a la persona que recibe el servicio.
- El día corresponde a la fecha local de la barbería.
- Las cantidades de citas deben ser números enteros no negativos.
- Las entradas inválidas generan ValueError.

La función recibe las cantidades de citas existentes previamente contabilizadas. La implementación no utiliza una base de datos ni administra solicitudes concurrentes.

## 11.3 R3 de escenario a prueba

- `.feature`: [features/agenda.feature](../features/agenda.feature)
- Prueba de aceptación: [tests/aceptacion/test_agenda_aceptacion.py](../tests/aceptacion/test_agenda_aceptacion.py)
- Commit: [95edf89](https://github.com/Fedemaster11/apartalo-barberia-filo/commit/95edf89)

Se desarrollaron nueve escenarios parametrizados para comprobar las restricciones de agenda y sus valores límite.

Las pruebas siguen la estructura Dado, Cuando y Entonces.

Resultado de la suite después de incorporar las pruebas de aceptación:

```text
50 passed in 0.40s
```

## 11.4 Un requisito no funcional más

- **Restricción:** [#19 — Soportar la carga de reservas en hora pico](https://github.com/Fedemaster11/apartalo-barberia-filo/issues/19).
- **Por qué esta y no otra:** Elegí escalabilidad porque R3 permite simular solicitudes de reserva y comprobar la capacidad de procesamiento de la función de agenda.
- **Prueba:** [tests/rnf/test_escalabilidad.py](../tests/rnf/test_escalabilidad.py).
- **Commit:** [97b3b03](https://github.com/Fedemaster11/apartalo-barberia-filo/commit/97b3b03).

Resultados obtenidos:

| Indicador | Esperado | Obtenido |
|---|---:|---:|
| Solicitudes simuladas | 40 | 40 |
| Procesamiento correcto | >= 99 % | 100 % |
| Tiempo de procesamiento | <= 3600 s | 0.000037 s |

```text
Solicitudes: 40
Procesadas correctamente: 40
Porcentaje de exito: 100.00%
Tiempo de procesamiento: 0.000037 segundos

3 passed, 48 deselected in 0.23s
```

La simulación demuestra que la función de agenda puede procesar 40 solicitudes válidas consecutivas dentro del tiempo establecido. No constituye una prueba de carga de una aplicación completa con usuarios concurrentes, base de datos o conexiones de red.

**Cómo quedó mi DoD:**

- [ ] El código está integrado en la rama main.
- [ ] Los criterios de aceptación fueron comprobados.
- [ ] Las pruebas unitarias y de aceptación están en verde.
- [ ] Las entradas inválidas se rechazan correctamente.
- [ ] Los escenarios BDD están actualizados.
- [ ] Los ciclos TDD están documentados mediante commits.
- [ ] La simulación del núcleo de agenda procesa al menos 40 solicitudes, con un mínimo del 99 % de éxito, dentro del tiempo establecido.
- [ ] La suite completa de pytest pasa antes de liberar una historia.

## 11.5 Cobertura de R3

- **Caminos** (cada `return` y cada `raise`): 5.

| Camino | Entrada de ejemplo | Resultado | Cubierto |
|---|---|---|---|
| Tipo de dato inválido | ("1", 0) | ValueError | Sí |
| Cantidad negativa | (-1, 0) | ValueError | Sí |
| Cliente con cita existente | (1, 0) | False | Sí |
| Horario completo | (0, 3) | False | Sí |
| Reserva permitida | (0, 2) | True | Sí |

- **Caminos que recorren mis pruebas:** 5 de 5.
- **Cobertura:** (5 / 5) × 100 = 100 %.
- **Resultado final de `pytest`:** 51 passed.

```text
51 passed in 0.30s
```

La cobertura calculada corresponde a los cinco caminos de salida de R3, según el criterio solicitado en el ejercicio.

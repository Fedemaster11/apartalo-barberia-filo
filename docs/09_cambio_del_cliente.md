
# 9. El cliente cambió de opinión
> Evidencia 2 · Ejercicio 1 · Temas 5, 6 y 7 · 🎩 PO

**El aviso de mi cliente:**

Don Rogelio: "El 50 % espanta a la gente. Mejor que les cueste menos, pero que avisen."

**Regla que cambia:** R2 — Cancelación.

Cancelar con 2 horas o más, pero menos de 24 horas, cuesta el 30 % del total (antes 50 %). Lo demás sigue igual.

## 9.1 La historia del cambio

- Issue nuevo: [#22](https://github.com/Fedemaster11/apartalo-barberia-filo/issues/22)
- Historia original: [#16](https://github.com/Fedemaster11/apartalo-barberia-filo/issues/16)

La historia original se conserva como registro de los requisitos anteriores.

## 9.2 Análisis de impacto

| Elemento | ¿Cambia, se queda igual o hay que revisarlo? | Por qué |
|---|---|---|
| Historia #22 | Nueva | Representa el cambio solicitado por el cliente. |
| Historia #16 | Se queda igual | Se conserva como registro histórico del cargo del 50 %. |
| Historia #15 | Se queda igual | Las cancelaciones con 24 horas o más siguen siendo gratuitas. |
| Historia #17 | Se queda igual | Las cancelaciones con menos de 2 horas mantienen el cargo del 100 %. |
| Historia #7 | Se queda igual | El no-show mantiene el cargo del 100 %. |
| features/cancelacion.feature | Cambia | Se actualizan los escenarios al 30 %. |
| features/total.feature | Se queda igual | Los precios y descuentos no cambian. |
| tests/aceptacion/test_cancelacion_aceptacion.py | Cambia | Se modifican los resultados esperados y se agregan valores límite. |
| tests/unitarias/test_reglas.py | Cambia | La prueba de cancelación con exactamente 2 horas debe esperar el 30 %. |
| tests/rnf/test_robustez.py | Hay que revisarlo | Se debe comprobar que las validaciones siguen funcionando. |
| calcular_cargo_cancelacion() | Cambia | El porcentaje pasa de 0.5 a 0.3. |
| calcular_total() | Se queda igual | La regla R1 no cambia. |
| docs/02_backlog.md | Cambia | Se incorpora la nueva historia. |
| README.md | Hay que revisarlo | Puede contener referencias a la regla anterior. |
| docs/05_sprint1.md | Se queda igual | Conserva los resultados históricos del Sprint 1. |
| CHANGELOG.md | Cambia | Se documentará el cambio en la versión 1.0. |

## 9.3 Refinamiento

- **Prioridad (MoSCoW):** Must.
- **Puntos:** 3 SP.
- **¿Cabe en mi carga máxima actualizada?** Sí.

Velocidades de referencia: 18 y 16 SP.
Velocidad real del Sprint 1: 3 SP.

Carga máxima anterior:

(14 + 18 + 16) / 3 / 2 = 8 SP.

Carga máxima actualizada:

(18 + 16 + 3) / 3 / 2 = 6.17 SP.

Como la historia tiene 3 SP, se encuentra dentro de la carga máxima actualizada.

- **Si la dividí:** No fue necesario dividirla.

## 9.4 Escenarios actualizados

Archivo modificado: `features/cancelacion.feature`

Valores límite nuevos que agregué:

- 1.99 horas: cargo del 100 %.
- 2 horas: cargo del 30 %.
- 2.01 horas: cargo del 30 %.
- 23.99 horas: cargo del 30 %.
- 24 horas: sin cargo.
- 24.01 horas: sin cargo.

Se conserva el escenario de no-show con un cargo del 100 %.

## 9.5 Tabla FIT: antes y después

🎩 Desarrollador

| Total (MXN) | Horas de anticipación | Esperado antes del aviso | Esperado ahora | ¿Mi código actual pasaría? (predicción) | Resultado real |
|---|---|---|---|---|---|
| $200 | 1 | $200 | $200 | ✅ | Pendiente |
| $200 | 1.99 | $200 | $200 | ✅ | Pendiente |
| $200 | 2 | $100 | $60 | ❌ | Pendiente |
| $200 | 2.01 | $100 | $60 | ❌ | Pendiente |
| $200 | 23 | $100 | $60 | ❌ | Pendiente |
| $200 | 23.99 | $100 | $60 | ❌ | Pendiente |
| $200 | 24 | $0 | $0 | ✅ | Pendiente |
| $200 | 24.01 | $0 | $0 | ✅ | Pendiente |
| $200 | 48 | $0 | $0 | ✅ | Pendiente |

Predigo que cuatro casos fallarán porque el código actual todavía aplica el 50 % de penalización dentro del intervalo de 2 a menos de 24 horas.

Los resultados reales se completarán después de ejecutar pytest en el Ejercicio 3.

## 9.6 Reflexión: ¿por qué en cascada sería caro?

En cascada, este cambio podría obligarnos a regresar a las fases de análisis, diseño y pruebas, generando retrabajo. En ágil podemos incorporar el cambio como una historia nueva y modificar únicamente los componentes afectados.

Esto refleja el valor del manifiesto ágil "respuesta ante el cambio sobre seguir un plan". Además, las pruebas existentes permiten verificar que el cambio no rompe las demás reglas.

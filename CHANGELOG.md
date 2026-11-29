
# Registro de cambios

Todos los cambios importantes del proyecto Apártalo — Barbería Filo, organizados por versión.

## [v1.0] — Sprint 2 (11 – 23 nov 2026)

Cierre documentado el 29 de noviembre de 2026.

### Agregado

- Implementación de R3: máximo una cita por cliente al día.
- Restricción de un máximo de tres citas por horario.
- Función `puede_reservar()` con validación de entradas.
- Nueve escenarios parametrizados de aceptación para R3.
- Prueba del requisito no funcional de escalabilidad mediante 40 solicitudes simuladas.
- Actualización de la Definition of Done.
- Burndown del Sprint 2.
- Consultas SQL comparativas de ambos sprints.
- Propuesta de organización empresarial mediante Scrum de scrums.

### Cambiado

- El cargo por cancelar con al menos 2 horas y menos de 24 horas de anticipación disminuyó del 50 % al 30 %, según la solicitud de Don Rogelio.
- Actualización de las pruebas unitarias, escenarios BDD, pruebas de aceptación y tabla FIT de R2.
- Actualización de la planeación mediante la velocidad real del Sprint 1.

### Corregido

- Validación de cantidades negativas y tipos de datos inválidos en R3.
- Adaptación de los resultados esperados de las pruebas al nuevo porcentaje de cancelación.
- Verificación de los valores límite de las restricciones de agenda.

### Resultados

- 30 puntos comprometidos.
- 13 puntos entregados.
- 43.33 % de cumplimiento.
- Historias aceptadas: #8, #9 y #22.
- 51 pruebas automatizadas aprobadas.
- Cobertura de los cinco caminos de salida de R3: 100 %.

### Pendiente

- Historias #5, #7, #15 y #17.
- Validación de escalabilidad de un sistema completo con concurrencia y persistencia (#19).
- Nueva historia para consultar el cargo antes de confirmar una cancelación (#23).

## [v0.1] — Sprint 1 (27 oct – 9 nov 2026)

### Agregado

- Implementación de R1: cálculo del precio de corte y barba.
- Descuento del 15 % por servicio combinado.
- Descuento de $20 para clientes frecuentes.
- Implementación inicial de R2: cálculo de cargos por cancelación.
- Cargo del 50 % para cancelaciones con al menos 2 horas y menos de 24 horas de anticipación.
- Cancelación gratuita con 24 horas o más de anticipación.
- Cargo del 100 % para cancelaciones tardías y no-show.
- Pruebas unitarias y de aceptación.
- Pruebas del requisito no funcional de robustez.
- Configuración del Product Backlog y tablero Kanban.

### Resultados

- 17 puntos comprometidos.
- 3 puntos entregados.
- 17.65 % de cumplimiento.
- Historia aceptada: #16.
- Base técnica de R1 y R2 implementada.
- Historias pendientes trasladadas al Sprint 2: #5, #7, #15 y #17.

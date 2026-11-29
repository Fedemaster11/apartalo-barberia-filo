
# 12. El burndown y las herramientas
> Evidencia 2 · Ejercicio 4 · Temas 12, 13 y 14

## Parte A — El burndown del Sprint 2 · 🎩 SM

Archivo: [burndown_sprint2.xlsx](../burndown_sprint2.xlsx)

![Burndown del Sprint 2](img/burndown_sprint2.png)

### Resumen del sprint

| Indicador | Resultado |
|---|---:|
| Días hábiles planificados | 9 |
| Capacidad planificada | 13.50 h |
| Historias y RNF comprometidos propuestos | 8 |
| Tareas | 23 |
| Trabajo estimado inicial | 10.75 h |
| Trabajo completado estimado | 6.25 h |
| Trabajo restante estimado | 4.50 h |
| Porcentaje de avance estimado | 58.14 % |

**Perfil de Layton al que se parece:**

Expected (Esperado), aunque con un retraso sostenido respecto a la línea ideal y sin llegar a cero al finalizar el sprint.

No coincide completamente con el perfil original de Layton, porque quedaron tareas pendientes.

**Justificación con días concretos:**

| Día | Horas ideales restantes | Horas restantes simuladas |
|---|---:|---:|
| Día 0 | 10.75 | 10.75 |
| Día 1 | 9.56 | 10.50 |
| Día 2 | 8.36 | 10.00 |
| Día 3 | 7.17 | 9.50 |
| Día 4 | 5.97 | 8.50 |
| Día 5 | 4.78 | 7.50 |
| Día 6 | 3.58 | 6.75 |
| Día 7 | 2.39 | 6.25 |
| Día 8 | 1.19 | 5.25 |
| Día 9 | 0.00 | 4.50 |

Durante los primeros tres días simulados, la reducción de trabajo es inferior a la línea ideal. Entre los días 4 y 6 se observa una disminución más pronunciada.

Al finalizar el día 9 todavía quedan 4.50 horas estimadas de trabajo. Esto representa el alcance pendiente de las historias #5, #15, #17 y #7.

Los datos diarios corresponden a una simulación retrospectiva basada en las estimaciones del backlog y el avance técnico comprobado. No se realizaron los cinco commits diarios durante el periodo original del sprint.

**Decisión del PO sobre el alcance (si aplica):**

Como Product Owner, prioricé el cambio solicitado por Don Rogelio (#22), las restricciones de agenda (#8 y #9) y la comprobación del requisito no funcional (#19).

La propuesta para el trabajo restante es trasladar al siguiente sprint aquellas historias cuyos criterios de aceptación no se hayan completado al realizar la revisión final.

El objetivo principal es preservar la calidad del código y evitar liberar funcionalidades incompletas.

**Impedimento y qué hizo el SM:**

El principal impedimento fue acumular trabajo pendiente del Sprint 1 y combinarlo con los nuevos requisitos del Sprint 2.

Además, la planificación de 30 story points resultó ambiciosa frente a una velocidad real anterior de solamente 3 puntos.

Como Scrum Master, organicé las tareas por actividad, prioricé las reglas de negocio, utilicé TDD para detectar errores tempranamente y reconstruí el burndown a partir de las estimaciones y evidencias disponibles.

Para el siguiente sprint propongo realizar un seguimiento diario y ajustar el compromiso a la velocidad real del equipo.

## Parte B — Mi proyecto en otras herramientas

### Tabla de equivalencias

| Concepto | En mi GitHub Project | En TFS | En HP Agile Manager |
|---|---|---|---|
| Product backlog | Vista Product Backlog con issues ordenados por prioridad | Product Backlog | Product Backlog > Backlog |
| Historia de usuario | Issue con formulario de Historia de usuario | Product Backlog Item (PBI) | User Story |
| Tarea | Lista de tareas dentro del issue | Task, asociada al PBI | Task, asociada a la User Story |
| Sprint / iteración | Campo Sprint de tipo Iteration | Iteration | Sprint |
| Release (versión) | GitHub Releases y tags | Iteración superior que agrupa sprints | Release Management > Releases |
| Capacidad del equipo | Documento de planeación y plantilla Excel | Capacity | Team Member Default Capacity y capacidad individual |
| Tablero de tareas | Vista Board agrupada por Status | Agile Task Board | Task Board |
| Burndown | Archivo burndown_sprint2.xlsx | Iteration Burndown Chart | Gráficas Burndown del Dashboard |
| Velocidad esperada | Story points comprometidos y cálculo manual | Forecast mediante velocidad estimada | Expected Velocity |
| Tablero de indicadores (dashboard) | Vistas del Project, Insights y métricas SQL | Team Web Access, página del equipo | Dashboard |

**Lo que no existe en alguna herramienta y cómo lo resolví:**

GitHub Projects permite organizar historias de usuario, prioridades, iteraciones y estados, pero no ofrece directamente el mismo sistema de planificación de capacidad por actividad y días libres que TFS.

Para resolver esta limitación utilicé:

- Excel para calcular la capacidad y el trabajo restante.
- GitHub Issues para registrar las tareas y los criterios de aceptación.
- GitHub Projects para gestionar las historias y sus estados.
- Python y SQL para calcular las métricas del proyecto.
- Git y pytest para conservar evidencia de los cambios y verificar la calidad del código.

HP Agile Manager y TFS se analizan utilizando las versiones históricas estudiadas en los Temas 13 y 14. Sus equivalentes modernos se encuentran en ALM Octane y Azure DevOps, respectivamente.

### Matriz de decisión para Apártalo

Escala de evaluación:

- 1: Muy desfavorable.
- 2: Desfavorable.
- 3: Aceptable.
- 4: Favorable.
- 5: Muy favorable.

| Criterio | Peso | Excel | Jira Cloud | Azure DevOps Services | GitHub Projects |
|---|:-:|:-:|:-:|:-:|:-:|
| Propósito (funciones de Scrum) | 25 | 2 | 5 | 5 | 4 |
| Políticas y seguridad | 20 | 3 | 4 | 5 | 4 |
| Equipos distribuidos | 15 | 2 | 5 | 5 | 5 |
| Costo y licencias | 15 | 5 | 3 | 3 | 5 |
| Soporte e integración | 15 | 2 | 4 | 4 | 5 |
| Curva de aprendizaje | 10 | 5 | 3 | 2 | 4 |
| **Puntaje ponderado** | **100** | **2.95** | **4.15** | **4.25** | **4.45** |

### Justificación de los pesos

El propósito recibe el mayor peso porque Apártalo necesita gestionar múltiples equipos Scrum y ocho aplicaciones.

La seguridad recibe el segundo mayor peso debido al requisito del consultorio Sonrisa de mantener los datos de sus pacientes fuera de la herramienta de gestión.

Los equipos distribuidos, los costos y la integración reciben 15 puntos cada uno debido al presupuesto limitado de la startup, el trabajo remoto desde Guadalajara y el uso existente de GitHub.

La curva de aprendizaje recibe 10 puntos, ya que el equipo debe adoptar la herramienta sin afectar considerablemente su productividad.

Las calificaciones son estimaciones comparativas para el contexto de Apártalo, no resultados de una auditoría de seguridad ni cotizaciones comerciales.

**Operación de la opción ganadora:**

GitHub Projects:

(25 × 4 + 20 × 4 + 15 × 5 + 15 × 5 + 15 × 5 + 10 × 4) / 100

= (100 + 80 + 75 + 75 + 75 + 40) / 100

= 445 / 100

= 4.45

**Frase para el director:**

Recomiendo utilizar GitHub Projects como herramienta principal de gestión de Apártalo porque permite centralizar el código, las historias de usuario, las pruebas y la colaboración de los equipos distribuidos, aprovechando la infraestructura existente y reduciendo el costo y la complejidad de adopción.

**Riesgo:**

GitHub Projects tiene limitaciones en la gestión avanzada de capacidad y métricas Scrum. Además, una configuración incorrecta de permisos podría exponer información interna.

Para reducir estos riesgos, utilizaría proyectos privados para el trabajo empresarial, controles de acceso, revisiones periódicas de permisos, herramientas complementarias para las métricas y una política que prohíba almacenar datos personales o clínicos de pacientes en los issues, archivos y comentarios.

La información clínica debe permanecer exclusivamente en los sistemas autorizados para su tratamiento.

### Referencias

- Tecmilenio. Tema 12: Herramientas Scrum.
- Tecmilenio. Tema 13: HP Agile Manager.
- Tecmilenio. Tema 14: Team Foundation Server.
- Layton, M. (2012). Agile Project Management for Dummies. Wiley.

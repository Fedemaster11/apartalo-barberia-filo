
# 13. Apártalo crece
> Evidencia 2 · Ejercicio 5 · Tema 10 · 🎩 SM de toda la empresa

## 13.1 La estructura

**¿Figura 1, Figura 2 o una combinación? Por qué:**

Utilizaría una combinación de las Figuras 1 y 2 del Tema 10.

La Figura 1 permite que varios equipos trabajen sobre un mismo Product Backlog, mientras que la Figura 2 permite administrar diferentes backlogs bajo una estrategia empresarial coordinada por un Product Manager.

Apártalo necesita mantener un núcleo común de reservas, pagos y cancelaciones, pero también atender los requisitos particulares de sus ocho clientes.

Por ello, propongo cinco equipos técnicos, dos Product Backlogs y dos responsables de producto.

```mermaid
flowchart TD
    PM["Product Manager y PO 1"]
    PO2["PO 2 - Aplicaciones"]

    PM --> BC["Backlog del núcleo"]
    PM --> PO2
    PO2 --> BA["Backlog de aplicaciones"]

    BC --> N["Equipo núcleo<br/>5 desarrolladores<br/>2 testers<br/>1 DBA"]

    BA --> A["Equipo A<br/>Barbería Filo y Veterinaria Huellitas<br/>5 devs y 1 tester"]

    BA --> B["Equipo B<br/>Taller Pistón y Gimnasio Pulso<br/>4 devs y 1 tester"]

    BA --> C["Equipo C<br/>Sala Común y Escuela Lingo<br/>4 devs y 1 tester"]

    BA --> D["Equipo D<br/>Consultorio Sonrisa y La Cancha<br/>4 devs y 1 tester"]

    S["Especialistas compartidos<br/>1 DBA y 2 diseñadores"]

    N --- SS["Scrum de scrums"]
    A --- SS
    B --- SS
    C --- SS
    D --- SS
    S --- SS
```

| Equipo | Integrantes (devs, testers, otros) | Backlog | PO | Qué construye |
|---|---|---|---|---|
| Núcleo | 5 devs, 2 testers, 1 DBA = 8 | Núcleo común | PO 1 | Reservas, pagos, cancelaciones y servicios compartidos |
| Equipo A | 5 devs, 1 tester = 6 | Aplicaciones | PO 2 | Barbería Filo y Veterinaria Huellitas |
| Equipo B | 4 devs, 1 tester = 5 | Aplicaciones | PO 2 | Taller Pistón y Gimnasio Pulso |
| Equipo C | 4 devs, 1 tester = 5 | Aplicaciones | PO 2 | Sala Común y Escuela Lingo |
| Equipo D | 4 devs, 1 tester = 5 | Aplicaciones | PO 2 | Consultorio Sonrisa y La Cancha |
| Especialistas compartidos | 1 DBA y 2 diseñadores = 3 | Apoyo transversal | Ambos PO | Bases de datos, experiencia de usuario y diseño |
| Producto | 2 responsables = 2 | Ambos backlogs | PO 1 y PO 2 | Estrategia, requisitos y priorización |
| **Total** | **34 personas** | **2 backlogs** | **2 PO** | **8 aplicaciones y núcleo común** |

### Distribución del personal

| Perfil | Disponible | Asignado |
|---|---:|---:|
| Desarrolladores | 22 | 22 |
| Testers | 6 | 6 |
| DBA | 2 | 2 |
| Diseñadores | 2 | 2 |
| Personal de producto | 2 | 2 |
| **Total** | **34** | **34** |

Cada aplicación tendrá un equipo de referencia permanente y un responsable técnico de contacto con el cliente.

Dentro del backlog de aplicaciones se utilizarán etiquetas y vistas por cliente para separar los requisitos de cada producto.

**¿Hay Product Manager? ¿Quién?**

Sí. Una de las dos personas de producto asumirá el papel de Product Manager y PO del núcleo común.

La segunda persona será PO de las aplicaciones y mantendrá comunicación con los ocho clientes.

El Product Manager será responsable de la estrategia general, la priorización entre productos y la coordinación de las dependencias.

Las funciones de facilitación Scrum se distribuirán entre integrantes existentes con capacitación adecuada, sin agregar personas al total de 34 empleados.

## 13.2 Los tamaños, justificados

- **Regla de Deloitte 1 (más de 10 se divide):**

La propuesta divide el trabajo en cinco equipos técnicos de entre cinco y ocho integrantes.

Ninguno supera las diez personas. Esto reduce la complejidad de comunicación y facilita la colaboración.

Incluso considerando la participación de los Product Owners, ningún equipo supera el límite recomendado.

- **Regla de Deloitte 2 (un par de testers por cada 4 o 5 desarrolladores):**

La empresa cuenta con 22 desarrolladores y únicamente 6 testers.

Con una proporción de dos testers por cada cinco desarrolladores, se necesitarían aproximadamente nueve testers. Si se aplicara estrictamente la proporción dentro de los cinco equipos propuestos, se necesitarían diez.

Por lo tanto, no es posible cumplir completamente esta recomendación con el personal disponible.

Asignaría dos testers al núcleo común, debido a que sus errores podrían afectar simultáneamente a las ocho aplicaciones.

Los cuatro testers restantes se distribuirían entre los equipos de aplicaciones.

Para reducir el riesgo utilizaría:

- Desarrollo dirigido por pruebas (TDD).
- Pruebas unitarias y de aceptación automatizadas.
- Integración continua.
- Revisiones de código.
- Apoyo temporal entre testers según el riesgo de cada liberación.
- Responsabilidad compartida de la calidad entre desarrolladores y testers.

- **Otra cifra del Tema 10:**

Davis (2013) recomienda equipos pequeños de siete personas, más o menos dos, es decir, entre cinco y nueve integrantes.

Los cinco equipos técnicos propuestos tienen 5, 5, 5, 6 y 8 integrantes, por lo que todos se encuentran dentro de este intervalo.

También se respeta la recomendación de la Guía de Scrum 2020 de mantener equipos de diez personas o menos.

- **Qué hago con los 2 DBA y los 2 diseñadores:**

Un DBA estará asignado al equipo del núcleo común porque este administra las estructuras de datos utilizadas por todas las aplicaciones.

El segundo DBA proporcionará apoyo transversal a los equipos de aplicaciones.

Los dos diseñadores serán especialistas compartidos. Cada uno tendrá asignadas principalmente cuatro aplicaciones.

Utilizarán un sistema de diseño común para evitar duplicar componentes y mantener consistencia visual.

Su participación será planificada antes de cada sprint, evitando asignarlos simultáneamente a demasiadas tareas.

## 13.3 Scrum de scrums

- **Quién va:**

Un representante técnico de cada uno de los cinco equipos, el Product Manager y el facilitador Scrum correspondiente.

Los DBA, diseñadores y el PO de aplicaciones participarán cuando existan dependencias que requieran su intervención.

- **Cada cuánto:**

Tres veces por semana, lunes, miércoles y viernes, durante aproximadamente 15 minutos.

Durante liberaciones importantes o cuando exista un impedimento crítico, la coordinación será diaria.

- **Qué se coordina:**

  - Dependencias entre aplicaciones y núcleo común.
  - Cambios en interfaces y servicios compartidos.
  - Integración de código.
  - Impedimentos entre equipos.
  - Disponibilidad de especialistas.
  - Riesgos técnicos y de seguridad.
  - Fechas de liberación.

Cada representante explica qué terminó su equipo, qué necesita de otros equipos y qué trabajo podría afectar a los demás.

- **Ejemplo con el cambio de mi cliente:**

Don Rogelio solicitó reducir del 50 % al 30 % el cargo por cancelar una cita con al menos dos horas y menos de 24 horas de anticipación.

Si el porcentaje estuviera definido directamente en el núcleo común, modificarlo podría cambiar involuntariamente las reglas de cancelación de otras aplicaciones.

En el Scrum de scrums, el Equipo A presentaría el cambio y el equipo del núcleo propondría convertir la política de cancelación en una configuración independiente para cada aplicación.

El equipo del núcleo desarrollaría el mecanismo común y el Equipo A configuraría el porcentaje del 30 % para Barbería Filo.

Los demás equipos verificarían mediante pruebas de regresión que sus políticas de cancelación permanecen sin cambios.

Así se atendería la solicitud de Don Rogelio sin afectar a los otros siete clientes.


## 13.4 La colaboración, con mis datos

| Medición | Operación | Resultado |
|---|---|---|
| Velocidad del periodo, Sprint 1 | 3 / 17 | 17.65 % |
| Velocidad del periodo, Sprint 2 | 13 / 30 | 43.33 % |
| Velocidad del periodo completo | (3 + 13) / (17 + 30) | 34.04 % |
| PO–cliente (0 a 10) | Evaluación hipotética del cliente | 8/10 |
| Equipo–cliente (1 a 10) | Evaluación hipotética del cliente | 7/10 |

Los resultados corresponden a las consultas SQL ejecutadas sobre las dos fotografías del tablero.

La velocidad aumentó de 3 a 13 puntos de historia y el cumplimiento mejoró 25.68 puntos porcentuales.

En el Sprint 2 se aceptaron las historias #22, #8 y #9, con 3, 5 y 5 puntos respectivamente.

El requisito no funcional #19 no se contabiliza como completamente entregado, porque su prueba corresponde a una simulación del núcleo de agenda y no a una aplicación completa bajo carga concurrente.

Las métricas corresponden al cierre tardío del 29 de noviembre de 2026.

**Evidencia:**

- [Consultas SQL](../metricas/consultas_s2.sql)
- [Fotografía del Sprint 1](../metricas/tablero.tsv)
- [Fotografía del Sprint 2](../metricas/tablero_s2.tsv)
- [Revisión y métricas finales](14_cierre_v1.md)

### Relación PO–cliente: 8/10

Considero que Don Rogelio podría otorgar una calificación de 8 porque el cambio solicitado se convirtió en una historia de usuario, se priorizó y se implementó correctamente.

Además, se conservaron los requisitos anteriores y se verificó que el nuevo porcentaje no afectara las otras reglas de cancelación.

No otorgaría una calificación perfecta debido a las historias pendientes y al retraso en el cierre del sprint.

### Relación equipo–cliente: 7/10

Considero que el cliente podría otorgar una calificación de 7 porque el proyecto cuenta con las tres reglas de negocio implementadas y 51 pruebas automatizadas aprobadas.

Sin embargo, todavía existen funcionalidades pendientes relacionadas con la consulta del precio y el registro de los estados de las citas.

Estas calificaciones representan una evaluación hipotética desde la perspectiva del cliente, no los resultados de una encuesta real.

**La relación más débil y qué cambiaría primero:**

La relación más débil es PO–equipo, medida mediante la velocidad del periodo.

A pesar de mejorar del 17.65 % al 43.33 %, todavía existe una diferencia considerable entre el trabajo comprometido y el entregado.

Para mejorar esta relación establecería compromisos más realistas, dividiría las historias grandes, verificaría la capacidad antes de iniciar cada sprint y revisaría diariamente el progreso.

También involucraría al PO en la resolución de dudas y en la negociación del alcance.

La velocidad observada de 13 SP servirá como referencia inicial para el siguiente sprint, considerando que deberá revisarse según la capacidad disponible.


## 13.5 Las estrategias

| Característica | ¿La protege mi diseño? | Cómo |
|---|---|---|
| Son pequeños | Sí | Los cinco equipos técnicos tienen entre cinco y ocho integrantes, reduciendo la complejidad de comunicación. |
| Siguen una estrategia común | Sí | El Product Manager coordina ambos backlogs y establece objetivos compartidos para las ocho aplicaciones. |
| Son conscientes del tamaño de la empresa | Sí | La estructura utiliza Scrum de scrums y especialistas compartidos para administrar dependencias entre equipos. |
| Tienen gente dedicada | No del todo | Los DBA, diseñadores y responsables de producto deben colaborar con varios equipos. Cómo reduzco el riesgo: asignaciones planificadas, límites de trabajo en progreso y ventanas de disponibilidad acordadas antes de cada sprint. |

### Reflexión final

El crecimiento de Apártalo no debe resolverse únicamente aumentando el número de desarrolladores.

Es necesario conservar equipos pequeños, establecer responsabilidades claras y coordinar las dependencias entre las aplicaciones y el núcleo común.

La estructura propuesta permite atender los requisitos particulares de cada cliente sin duplicar el desarrollo de los componentes compartidos.

### Referencias

- Tecmilenio. Tema 10: Scrum a nivel empresarial.
- Davis, B. (2013). Agile Practices for Waterfall Projects.
- Ambler, S. W. y Lines, M. (2012). Disciplined Agile Delivery.
- Schwaber, K. y Sutherland, J. (2020). La Guía de Scrum.

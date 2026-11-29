
# language: es
Característica: Validar disponibilidad de la agenda de Barbería Filo

  Esquema del escenario: Comprobar si una nueva reserva está permitida
    Dado que el cliente tiene <citas_cliente> citas ese día
    Y existen <citas_horario> citas en el horario solicitado
    Cuando el cliente intenta realizar una nueva reserva
    Entonces la reserva se permite: <permitida>

    Ejemplos:
      | citas_cliente | citas_horario | permitida |
      | 0             | 0             | sí        |
      | 0             | 1             | sí        |
      | 0             | 2             | sí        |
      | 0             | 3             | no        |
      | 0             | 4             | no        |
      | 1             | 0             | no        |
      | 1             | 2             | no        |
      | 1             | 3             | no        |
      | 2             | 0             | no        |

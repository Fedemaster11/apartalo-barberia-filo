"""Reglas de negocio de mi variante (Ejercicio 6).

Aquí van las funciones de R1 y R2. Escríbelas con TDD:
primero una prueba que falle (ROJO), luego el código mínimo para que pase (VERDE),
y después mejora el código sin romper las pruebas (REFACTOR).

Si una entrada no tiene sentido (horas negativas, un servicio que no existe, etc.),
la función debe lanzar ValueError.
"""
def calcular_total(corte, barba, visitas_mes):
    if corte and barba:
        total = 255
    elif corte:
        total = 180
    elif barba:
        total = 120
    else:
        raise ValueError("Debe seleccionarse al menos un servicio")

    if visitas_mes >= 5:
        total -= 20

    return total


def calcular_cargo_cancelacion(total, horas_anticipacion, no_show=False):
    if horas_anticipacion < 0:
        raise ValueError("Las horas de anticipación no pueden ser negativas")

    if no_show:
        return total

    if horas_anticipacion < 2:
        return total

    if 2 <= horas_anticipacion < 24:
        return round(total * 0.3, 2)

    if horas_anticipacion >= 24:
        return 0
    

def puede_reservar(citas_cliente_dia, citas_mismo_horario):
    if type(citas_cliente_dia) is not int or type(citas_mismo_horario) is not int:
        raise ValueError("Las cantidades de citas deben ser enteros")

    if citas_cliente_dia < 0 or citas_mismo_horario < 0:
        raise ValueError("Las cantidades de citas no pueden ser negativas")

    if citas_cliente_dia >= 1:
        return False

    if citas_mismo_horario >= 3:
        return False

    return True


import pytest
from time import perf_counter

from apartalo.reglas import puede_reservar


@pytest.mark.rnf
def test_carga_de_40_solicitudes():
    # Dado
    solicitudes = 40
    procesadas = 0

    inicio = perf_counter()

    # Cuando
    for i in range(solicitudes):
        citas_cliente = 0
        citas_horario = i % 3

        if puede_reservar(citas_cliente, citas_horario):
            procesadas += 1

    duracion = perf_counter() - inicio
    porcentaje_exito = procesadas / solicitudes * 100

    print(f"Solicitudes: {solicitudes}")
    print(f"Procesadas correctamente: {procesadas}")
    print(f"Porcentaje de exito: {porcentaje_exito:.2f}%")
    print(f"Tiempo de procesamiento: {duracion:.6f} segundos")

    # Entonces
    assert porcentaje_exito >= 99
    assert duracion <= 3600

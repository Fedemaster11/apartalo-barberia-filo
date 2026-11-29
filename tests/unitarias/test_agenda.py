
import pytest

from apartalo import reglas


@pytest.mark.unitaria
def test_cliente_sin_citas_puede_reservar():
    # Dado
    citas_cliente_dia = 0
    citas_mismo_horario = 0

    # Cuando
    resultado = reglas.puede_reservar(
        citas_cliente_dia,
        citas_mismo_horario
    )

    # Entonces
    assert resultado is True


@pytest.mark.unitaria
def test_cliente_con_una_cita_no_puede_reservar():
    # Dado
    citas_cliente_dia = 1
    citas_mismo_horario = 0

    # Cuando
    resultado = reglas.puede_reservar(
        citas_cliente_dia,
        citas_mismo_horario
    )

    # Entonces
    assert resultado is False

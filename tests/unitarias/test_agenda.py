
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




@pytest.mark.unitaria
@pytest.mark.parametrize(
    "citas_mismo_horario, esperado",
    [
        (1, True),
        (2, True),
        (3, False),
        (4, False),
    ],
)
def test_limite_de_tres_citas(citas_mismo_horario, esperado):
    # Dado
    citas_cliente_dia = 0

    # Cuando
    resultado = reglas.puede_reservar(
        citas_cliente_dia,
        citas_mismo_horario
    )

    # Entonces
    assert resultado is esperado


@pytest.mark.unitaria
@pytest.mark.parametrize(
    "citas_cliente_dia, citas_mismo_horario",
    [
        (-1, 0),
        (0, -1),
        (0.5, 0),
        (0, 1.5),
        ("1", 0),
        (0, None),
        (True, 0),
    ],
)
def test_agenda_rechaza_entradas_invalidas(
    citas_cliente_dia,
    citas_mismo_horario
):
    # Cuando / Entonces
    with pytest.raises(ValueError):
        reglas.puede_reservar(
            citas_cliente_dia,
            citas_mismo_horario
        )

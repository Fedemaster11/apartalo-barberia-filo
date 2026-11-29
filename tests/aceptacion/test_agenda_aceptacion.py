
import pytest

from apartalo.reglas import puede_reservar


@pytest.mark.aceptacion
@pytest.mark.parametrize(
    "citas_cliente, citas_horario, permitida",
    [
        (0, 0, True),
        (0, 1, True),
        (0, 2, True),
        (0, 3, False),
        (0, 4, False),
        (1, 0, False),
        (1, 2, False),
        (1, 3, False),
        (2, 0, False),
    ],
)
def test_disponibilidad_agenda(
    citas_cliente,
    citas_horario,
    permitida
):
    # Dado
    # Las citas existentes del cliente y del horario solicitado

    # Cuando
    resultado = puede_reservar(
        citas_cliente,
        citas_horario
    )

    # Entonces
    assert resultado is permitida

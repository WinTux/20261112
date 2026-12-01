package main
import rego.v1
# Validar que los puertos sean correctos
deny contains msg if {
    some instruction in input.dockerfile[0]
    lower(instruction.Cmd) == "expose"

    some puerto in instruction.Value
    not puerto_valido(puerto)

    msg := sprintf(
        "El puerto %v no es válido, solo se permiten 7070 y 7071",
        [puerto]
    )
}

# Puerto válido 7070
puerto_valido(p) if {
    p == "7070"
}

puerto_valido(p) if {
    p == "7071"
}
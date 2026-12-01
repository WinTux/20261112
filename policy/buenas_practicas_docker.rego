package main
import rego.v1
# No usar tag latest
deny contains msg if {
    some instruction in input.dockerfile[0]
    lower(instruction.Cmd) == "from"

    imagen := lower(instruction.Value[0])
    endswith(imagen, ":latest")

    msg := sprintf(
        "No se debe usar el tag latest en FROM: %v",
        [imagen]
    )
}

# Dockerfile debe exponer al menos un puerto
deny contains msg if {
    not existe_expose
    msg := "El Dockerfile no expone nungún puero (no tiene EXPOSE)"
}
# Hay al menos un EXPOSE
existe_expose if {
    some instruction in input.dockerfile[0]
    lower(instruction.Cmd) == "expose"
}
package main
import rego.v1
# No ejecutarse como root
deny contains msg if {
    some instruction in input.dockerfile[0]
    lower(instruction.Cmd) == "user"

    some usuario in instruction.Value
    usuario_base := split(lower(usuario), ":")[0]

    usuario_base == "root"
    msg := "No se permite ejecutar el contenedor como root (USER root)"
}

deny contains msg if {
    some instruction in input.dockerfile[0]
    lower(instruction.Cmd) == "user"

    some usuario in instruction.Value
    usuario_base := split(lower(usuario), ":")[0]

    usuario_base == "0"
    msg := "No se permite ejecutar el contenedor como root (USER 0)"
}
package main
import rego.v1

deny contains msg if {
    some instruction in instructions
    lower(instruction.Cmd) == "user"
    some usuario in instruction.Value
    split(lower(usuario), ":")[0] == "root"
    msg := "No se permite ejecutar el contenedor como root (USER root)"
}

deny contains msg if {
    some instruction in instructions
    lower(instruction.Cmd) == "user"
    some usuario in instruction.Value
    split(lower(usuario), ":")[0] == "0"
    msg := "No se permite ejecutar el contenedor como root (USER 0)"
}
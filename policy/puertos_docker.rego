package main
import rego.v1

deny contains msg if {
    some instruction in instructions
    lower(instruction.Cmd) == "expose"
    some puerto in instruction.Value
    not puerto_valido(puerto)
    msg := sprintf("El puerto %v no es válido, solo se permiten 7070 y 7071", [puerto])
}

puerto_valido(p) if { p == "7070" }
puerto_valido(p) if { p == "7071" }
puerto_valido(p) if { p == "8888" }
puerto_valido(p) if { p == "8761" }
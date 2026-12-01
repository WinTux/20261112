package main
import rego.v1

deny contains msg if {
    some instruction in instructions
    lower(instruction.Cmd) == "from"
    imagen := lower(instruction.Value[0])
    endswith(imagen, ":latest")
    msg := sprintf("No se debe usar el tag latest en FROM: %v", [imagen])
}

deny contains msg if {
    not existe_expose
    msg := "El Dockerfile no expone ningún puerto (no tiene EXPOSE)"
}

existe_expose if {
    some instruction in instructions
    lower(instruction.Cmd) == "expose"
}
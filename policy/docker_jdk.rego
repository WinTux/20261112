package main
import rego.v1
# No permitir JDK 8
deny contains msg if {
    some instruction in input.dockerfile[0]
    lower(instruction.Cmd) == "from"

    imagen := lower(instruction.Value[0])
    contains(imagen, "jdk-8")

    msg := sprintf("No se permite usar JDK 8: %v", [imagen])
}

# No permitir JDK 11
deny contains msg if {
    some instruction in input.dockerfile[0]
    lower(instruction.Cmd) == "from"

    imagen := lower(instruction.Value[0])
    contains(imagen, "jdk-11")

    msg := sprintf("No se permite usar JDK 11: %v", [imagen])
}

# No permitir JDK 17
deny contains msg if {
    some instruction in input.dockerfile[0]
    lower(instruction.Cmd) == "from"

    imagen := lower(instruction.Value[0])
    contains(imagen, "jdk-17")

    msg := sprintf("No se permite usar JDK 17: %v", [imagen])
}

# No permitir JDK 21
deny contains msg if {
    some instruction in input.dockerfile[0]
    lower(instruction.Cmd) == "from"

    imagen := lower(instruction.Value[0])
    contains(imagen, "jdk-21")

    msg := sprintf("No se permite usar JDK 21: %v", [imagen])
}
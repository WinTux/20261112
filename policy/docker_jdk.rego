package main
import rego.v1

jdk_denegado(instruction, version) if {
    lower(instruction.Cmd) == "from"
    imagen := lower(instruction.Value[0])
    contains(imagen, sprintf("jdk-%v", [version]))
}

deny contains msg if {
    some instruction in instructions
    jdk_denegado(instruction, "8")
    msg := sprintf("No se permite usar JDK 8: %v", [lower(instruction.Value[0])])
}

deny contains msg if {
    some instruction in instructions
    jdk_denegado(instruction, "11")
    msg := sprintf("No se permite usar JDK 11: %v", [lower(instruction.Value[0])])
}

deny contains msg if {
    some instruction in instructions
    jdk_denegado(instruction, "17")
    msg := sprintf("No se permite usar JDK 17: %v", [lower(instruction.Value[0])])
}

deny contains msg if {
    some instruction in instructions
    jdk_denegado(instruction, "21")
    msg := sprintf("No se permite usar JDK 21: %v", [lower(instruction.Value[0])])
}
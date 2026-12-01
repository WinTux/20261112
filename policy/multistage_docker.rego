package main
import rego.v1

instructions contains instruction if {
    walk(input, [_, instruction])
    is_object(instruction)
    instruction.Cmd
}

# Asegurarse de que se use multistage para build
deny contains msg if {
    not es_multistage
    msg := "Dockerfile no usa multistage para build (no hay varios FROM)"
}

es_multistage if {
    from_count := count([instruction |
        some instruction in instructions
        lower(instruction.Cmd) == "from"
    ])
    from_count >= 2
}
#!/bin/bash
set -e

echo "Construyendo libro..."
CHAPTERS=(
    "python.md"
    "java.md"
    "golang.md"
    "cpp.md"
    "c.md"
)

COMBINED="book-combined.md"

> "$COMBINED"

# Solo agregamos los capítulos, sin "---" entre ellos
for chapter in "${CHAPTERS[@]}"; do
    if [ -f "$chapter" ]; then
        cat "$chapter" >> "$COMBINED"
        printf "\n\n" >> "$COMBINED"
        echo "Agregado: $chapter"
    else
        echo "No encontrado: $chapter"
    fi
done

echo "Libro combinado creado: $COMBINED"

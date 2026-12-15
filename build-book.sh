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


cat book-metadata.yaml >> "$COMBINED"
echo "" >> "$COMBINED"

for chapter in "${CHAPTERS[@]}"; do
    if [ -f "$chapter" ]; then
        echo "---" >> "$COMBINED"
        echo "" >> "$COMBINED"
        cat "$chapter" >> "$COMBINED"
        echo "" >> "$COMBINED"
        echo "Agregado: $chapter"
    else
        echo "XD No encontrado: $chapter"
    fi
done

echo "Libro combinado creado: $COMBINED"

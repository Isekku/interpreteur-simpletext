#!/bin/bash

# Vérifie qu'un argument a été donné
if [ "$#" -ne 1 ]; then
    echo "Usage : $0 <répertoire contenant les fichiers à traiter>"
    exit 1
fi

INPUT_DIR="$1"
OUTPUT_DIR="output"

# Vérifie que le répertoire d'entrée existe
if [ ! -d "$INPUT_DIR" ]; then
    echo "Erreur : '$INPUT_DIR' n'est pas un répertoire valide."
    exit 1
fi

# Crée le dossier de sortie s’il n’existe pas
mkdir -p "$OUTPUT_DIR"

# Parcourt tous les fichiers du dossier
for file in "$INPUT_DIR"/*; do
    if [ -f "$file" ]; then
        # Nom sans chemin ni extension
        filename=$(basename "$file")
        base="${filename%.*}"
        output_path="$OUTPUT_DIR/$base"

        echo "$file → $output_path"
        
        # Exécute le programme OCaml
        dune exec ./main.exe "$output_path" < "$file"
    fi
done

#!/usr/bin/env bash
set -euo pipefail

if [ $# -lt 1 ]; then
    echo "Uso: ./new_lab.sh <NombreCarpeta> [nombre_notebook_sin_extension]"
    echo "Ejemplo: ./new_lab.sh Tarea2-Ensambles ensambles_clasificacion"
    exit 1
fi

PROJECT_NAME="$1"
NB_NAME="${2:-$(echo "$PROJECT_NAME" | tr '[:upper:]-' '[:lower:]_')}"
REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TARGET_DIR="$REPO_ROOT/$PROJECT_NAME"

if [ -e "$TARGET_DIR" ]; then
    echo "Error: La carpeta '$PROJECT_NAME' ya existe."
    exit 1
fi

cp -r "$REPO_ROOT/_template" "$TARGET_DIR"

if [ "$NB_NAME" != "experimento" ]; then
    mv "$TARGET_DIR/notebooks/experimento.ipynb" "$TARGET_DIR/notebooks/${NB_NAME}.ipynb"
    sed -i "s/experimento\.ipynb/${NB_NAME}.ipynb/g" "$TARGET_DIR/README.md"
fi

sed -i "s/# Nombre del Proyecto/# ${PROJECT_NAME}/g" "$TARGET_DIR/README.md"

if command -v tectonic >/dev/null 2>&1; then
    (cd "$TARGET_DIR/report" && tectonic informe.tex >/dev/null)
    echo "✓ Proyecto '$PROJECT_NAME' creado y 'report/informe.pdf' compilado."
else
    echo "✓ Proyecto '$PROJECT_NAME' creado (instala tectonic para compilar informe.pdf)."
fi

echo "  - Notebook: $PROJECT_NAME/notebooks/${NB_NAME}.ipynb"
echo "  - Informe:  $PROJECT_NAME/report/informe.tex"

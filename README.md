# ML-2026-12

Repositorio de proyectos, experimentos y modelos de Machine Learning.

## Estructura por subproyecto (ej. `SVM-PCA/`)

```text
├── <proyecto>/
│   ├── data/
│   │   ├── raw/          # Datos originales e inmutables (ignorados por Git)
│   │   └── processed/    # Datos limpios y transformados listos para modelado (ignorados por Git)
│   ├── models/           # Modelos entrenados, pesos y checkpoints (ignorados por Git)
│   ├── notebooks/        # Jupyter notebooks de exploración y experimentación
│   └── src/              # Código fuente reutilizable (preprocesamiento, entrenamiento, evaluación)
├── .gitignore            # Reglas de exclusión para Python, datos y artefactos de ML
└── README.md             # Documentación general del repositorio
```

## Configuración recomendada

```bash
python3 -m venv .venv
source .venv/bin/activate
pip install --upgrade pip
```

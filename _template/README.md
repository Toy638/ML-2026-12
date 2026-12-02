# Nombre del Proyecto

Resumen ejecutivo del problema, metodología experimental y resultados clave.

## Estructura

```text
├── data/                        # Conjunto de datos local (ignorado en Git)
├── notebooks/
│   └── experimento.ipynb        # Implementación única, reproducible y autocontenida
├── report/
│   ├── figures/                 # Gráficos exportados para el informe
│   ├── informe.tex              # Informe en LaTeX (carta, 10pt, 2 columnas, máx. 4 págs.)
│   ├── mlmacros.sty             # Librería de paquetes y macros matemáticas/tablas
│   ├── referencias.bib          # Bibliografía BibTeX
│   └── informe.pdf              # Informe compilado
└── README.md
```

## Compilar el Informe

```bash
cd report && tectonic informe.tex
```

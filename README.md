# ML-2026-12

Repositorio de proyectos, experimentos e informes técnicos de Machine Learning.

## Proyectos

| Proyecto | Descripción | Entregables |
| :--- | :--- | :--- |
| [SVM-PCA](./SVM-PCA/) | Clasificación de neumonía en radiografías de tórax (*Chest X-Ray*) comparando representaciones (Píxeles crudos, PCA, HOG) y kernels SVM (RBF vs. alternativo). | [Notebook](./SVM-PCA/notebooks/chest_xray_svm.ipynb) · [Informe PDF](./SVM-PCA/report/informe.pdf) |

## Estructura estándar por proyecto

```text
<proyecto>/
├── data/                        # Datasets locales (ignorados en Git)
├── notebooks/                   # Notebooks reproducibles y autocontenidos
├── report/                      # Informe técnico en LaTeX (figuras, .tex, .bib, .pdf)
└── README.md                    # Resumen ejecutivo de métodos y resultados
```

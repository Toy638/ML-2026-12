# ML-2026-12

Repositorio de proyectos, laboratorios e informes técnicos de Machine Learning.

## Proyectos

| Proyecto | Descripción | Entregables |
| :--- | :--- | :--- |
| [SVM-PCA](./SVM-PCA/) | Clasificación de neumonía en radiografías de tórax (*Chest X-Ray*) comparando representaciones (Píxeles crudos, PCA, HOG) y kernels SVM (RBF vs. alternativo). | [Notebook](./SVM-PCA/notebooks/chest_xray_svm.ipynb) · [Informe PDF](./SVM-PCA/report/informe.pdf) |

## Crear un nuevo laboratorio o tarea

En lugar de copiar proyectos anteriores con texto viejo, usa la plantilla limpia [`_template/`](./_template/) (ya alineada con los 20 indicadores de evaluación, letra 10pt a dos columnas y `mlmacros.sty`) ejecutando:

```bash
./new_lab.sh <NombreProyecto> [nombre_notebook]
# Ejemplo:
./new_lab.sh Tarea2-Arboles arboles_random_forest
```

Esto crea la carpeta completa con `data/`, `notebooks/<nombre_notebook>.ipynb`, `report/` y compila automáticamente el `informe.pdf` inicial con `tectonic`.

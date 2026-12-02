# Clasificación de Radiografías de Tórax con SVM, PCA y Descriptores Clásicos

Estudio experimental de clasificación binaria de radiografías pediátricas de tórax (**NORMAL** vs. **PNEUMONIA**) sobre el conjunto de datos clínico *Chest X-Ray Images*, evaluando el impacto de la representación vectorial y la elección del kernel en Máquinas de Soporte Vectorial (SVM).

## Diseño Experimental

Se evalúan sistemáticamente **6 configuraciones** (3 estrategias de extracción de características $\times$ 2 kernels SVM) bajo métricas de desempeño por clase, costo computacional y sensibilidad clínica:

1. **Representaciones vectoriales:**
   - **Línea base (Píxeles unificados):** redimensionamiento estandarizado en escala de grises y aplanamiento directo.
   - **Reducción de dimensionalidad (PCA):** proyección ortogonal con número de componentes seleccionado según la curva de varianza explicada acumulada.
   - **Descriptores de bordes/textura (HOG):** *Histogram of Oriented Gradients* para capturar estructuras anatómicas y opacidades pulmonares invariantes a iluminación local.
2. **Clasificadores SVM:**
   - **Kernel RBF** ($\exp(-\gamma \|x - x'\|^2)$) con búsqueda de hiperparámetros justificada experimental y bibliográficamente.
   - **Kernel alternativo** (Polinomial / Lineal) contrastado bajo el mismo protocolo de validación estratificada y manejo de desbalance de clases.

## Estructura del Proyecto

```text
SVM-PCA/
├── data/                        # Colocar aquí chest_xray/ (train, val, test) - ignorado en Git
├── notebooks/
│   └── chest_xray_svm.ipynb     # Implementación única, reproducible y autocontenida
├── report/
│   ├── figures/                 # Gráficos vectoriales/alta resolución generados desde el notebook
│   ├── informe.tex              # Fuente LaTeX (formato carta, 10pt, 2 columnas, máx. 4 páginas)
│   ├── referencias.bib          # Bibliografía en formato BibTeX
│   └── informe.pdf              # Informe técnico compilado
└── README.md                    # Documentación general del proyecto
```

## Ejecución y Compilación del Informe

### 1. Datos
Descarga el dataset [Chest X-Ray Images (Pneumonia)](https://www.kaggle.com/datasets/paultimothymooney/chest-xray-pneumonia) y descomprímelo dentro de `SVM-PCA/data/chest_xray/` conservando las subcarpetas `train/`, `val/` y `test/`.

### 2. Entorno Python
```bash
python3 -m venv .venv
source .venv/bin/activate
pip install numpy pandas matplotlib seaborn scikit-learn scikit-image jupyter
```

### 3. Compilar el informe LaTeX
El proyecto utiliza `tectonic` para compilar `informe.tex` y `referencias.bib` directamente a `informe.pdf`:
```bash
cd SVM-PCA/report
tectonic informe.tex
```


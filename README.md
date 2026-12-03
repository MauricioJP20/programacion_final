# programacion_final
Mauricio Jurado - Programación orientada a análisis de datos - Ana Laura Diedrich

Analisis y creacion de dashboard en base a dataset amazon laptop prices

sitio web de github pages: (https://mauriciojp20.github.io/programacion_final/dashboard.html)

estructura del repo:

* `descarga y limpieza.qmd`: Descarga del dataset, eliminación de más de 1.000 registros duplicados e imputación de valores faltantes (`NA`) mediante mediana y moda.
* `Analisis_Exploratorio_de_Datos.qmd`: Informe de análisis univariado, bivariado y multivariado con visualizaciones y conclusiones.
* `dashboard.qmd`: Tablero interactivo con resumen ejecutivo, diccionario de variables, estadísticas descriptivas, matriz de correlación, pair plot, explorador con filtros cruzados (`crosstalk`).
* `ejecutar_pipeline.sh`: Script Bash reproducible que ejecuta el flujo de trabajo.
* `datos procesados/`: Dataset limpio listo para su consumo.
* `docs/`: Archivos HTML compilados para el despliegue en GitHub Pages.

dependencias de R: 

```r
install.packages(c("tidyverse", "plotly", "DT", "GGally", "crosstalk", "knitr"))
```

Reproducir (copiar y pegar):

git clone [https://github.com/MauricioJP20/programacion_final.git](https://github.com/MauricioJP20/programacion_final.git)
cd programacion_final
chmod +x ejecutar_pipeline.sh
./ejecutar_pipeline.sh


Objetivos: 
  - Crear notebook quarto con código R y tidyverse para limpieza (hecho 2/12/26 04:53)
  - Justificar decisiones de limpieza en celdas de texto (hecho 2/12/26 04:53)
      - observaciones: Se limpiaron todos los NA con promedios o moda segun corresponda, y se borraron mas de 1000 filas duplicadas
  - Crear dashboard que contenga estadistica descriptiva y explicación por variable (hecho 2/12/26 22:05)
  - Generar informe EDA (hecho 2/12/26 18:21)
      - observaciones: se crearon los gráficos y conclusiones de los mismos
  - Incorporar aprendizajes de taller de Betsy (hecho 2/12/26 22:04)
  - Publicar en github pages (hecho 2/12/26 22:04)
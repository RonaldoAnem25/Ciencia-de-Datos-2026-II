# Búsqueda de hiperparámetros en R | ENA de Puno

¿Hasta qué punto permiten la provincia y las prácticas agrícolas clasificar si una unidad agropecuaria declara usar residuos pecuarios como abono? Comparamos Random Forest inicial, búsqueda en cuadrícula y búsqueda aleatoria.

## Datos y atribución

INEI, Encuesta Nacional Agropecuaria, capítulo 600. A. M. Zamora Valencia, T. K. Butrón Maquera, L. E. Cáceres Tacora y R. C. Mamani Mena (2026). *Peruvian National Agricultural Survey (ENA), Chapter 600: Unified Dataset on Agricultural and Livestock Waste Management Practices, 2014–2025*. [Zenodo, versión 1](https://doi.org/10.5281/zenodo.24371365), [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/). Se incluye el CSV nacional intacto, el diccionario de los autores y una tabla derivada al filtrar Puno y seleccionar columnas.

El archivo reúne 306 966 observaciones y 47 variables. Incluye 2014–2019 y 2022–2025. No contiene 2020 ni 2021. No se imputan esos años. El diccionario describe también indicadores del estudio de origen que aquí no se usan.

## Diseño

De las 16 531 observaciones con CCDD 21 se conservan 16 415 con encuesta completa, productor pequeño o mediano y datos válidos. El resultado es P602_4 (1 indica que reportó la práctica, 0 que no la marcó). Se excluyen las otras respuestas de P602. Se usan provincia (CCPP), cinco usos de residuos de cultivos (P601_1 a P601_5), minería cercana (P603) e información estatal (P604).

Cada ventana entrena con las ediciones anteriores y valida en 2022, 2023 o 2024. Se maximiza la media de la exactitud balanceada (promedio de sensibilidad y especificidad), para dar el mismo peso a ambas clases. El año 2025 queda reservado para prueba. Las proporciones describen la muestra sin ponderar. No permiten atribuir causas ni estimar tasas poblacionales.

## Reproducción en Positron

Abre la raíz del repositorio y selecciona R. Se probó con R 4.6.0 y randomForest 4.7-1.2. Ejecuta en la consola de R:

~~~r
if (!requireNamespace("randomForest", quietly = TRUE)) {
  install.packages("randomForest", repos = "https://cloud.r-project.org")
}
source("main.R")
~~~

El script ejecuta los nueve archivos en orden y vuelve a generar los resultados. El CSV ya está incluido y se comprueba mediante MD5. Si falta, se descarga desde Zenodo. Para la demostración puedes ejecutar cada script en orden en la misma sesión. La ejecución completa puede tardar varios minutos.

## Resultados de la prueba de 2025

![Exactitud balanceada en 2025](resultados/comparacion.png)

| Modelo | Validación balanceada | Prueba balanceada | Exactitud | F1 |
|---|---:|---:|---:|---:|
| Inicial | 63,93 % | 53,23 % | 81,26 % | 0,895 |
| Cuadrícula | 66,09 % | 54,40 % | 79,84 % | 0,885 |
| Aleatoria | 66,09 % | 54,40 % | 79,84 % | 0,885 |

La cuadrícula evaluó 12 configuraciones y la búsqueda aleatoria 5 sin reemplazo (semilla 2026). Son 36 y 15 ajustes de validación respectivamente. Ambas seleccionaron 6 variables candidatas por división (mtry), 51 árboles (ntree) y tamaño mínimo de nodo terminal 25 (nodesize). El modelo inicial usa 2, 500 y 1. La semilla de entrenamiento es 42.

En 2025, 1866 de 2311 unidades marcaron la opción de abono. El ajuste identificó 58 de los 445 negativos frente a 34 inicialmente, pero omitió 79 positivos frente a 22. Por eso la exactitud balanceada mejora 1,17 puntos y la general cae. El desempeño balanceado apenas supera el 50 % de predecir siempre la clase mayoritaria. El empate depende del sorteo y no demuestra que cinco pruebas basten en otros datos.

Consulta [métricas y matrices](resultados/metricas.csv), [cuadrícula](resultados/grid_search.csv) y [sorteo](resultados/random_search.csv). VN y VP son aciertos negativos y positivos. FP y FN son falsos positivos y negativos.

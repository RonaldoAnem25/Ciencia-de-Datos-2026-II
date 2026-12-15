# Búsqueda de hiperparámetros en R | ENA de Puno

¿Hasta qué punto permiten la provincia y las prácticas agrícolas clasificar si una unidad agropecuaria declara usar residuos pecuarios como abono? Comparamos Random Forest inicial, búsqueda en cuadrícula y búsqueda aleatoria.

## Datos y atribución

INEI, Encuesta Nacional Agropecuaria, capítulo 600. A. M. Zamora Valencia, T. K. Butrón Maquera, L. E. Cáceres Tacora y R. C. Mamani Mena (2026). *Peruvian National Agricultural Survey (ENA), Chapter 600: Unified Dataset on Agricultural and Livestock Waste Management Practices, 2014–2025*. [Zenodo, versión 1](https://doi.org/10.5281/zenodo.24371365), [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/). Se incluye el CSV nacional intacto, el diccionario de los autores y una tabla derivada al filtrar Puno y seleccionar columnas.

El archivo reúne 306 966 observaciones y 47 variables. Incluye 2014–2019 y 2022–2025. No contiene 2020 ni 2021. No se imputan esos años. El diccionario describe también indicadores del estudio de origen que aquí no se usan.

## Diseño

De las 16 531 observaciones con CCDD 21 se conservan 16 415 con encuesta completa, productor pequeño o mediano y datos válidos. El resultado es P602_4 (1 indica que reportó la práctica, 0 que no la marcó). Se excluyen las otras respuestas de P602. Se usan provincia (CCPP), cinco usos de residuos de cultivos (P601_1 a P601_5), minería cercana (P603) e información estatal (P604).

Cada ventana entrena con las ediciones anteriores y valida en 2022, 2023 o 2024. Se maximiza la media de la exactitud balanceada (promedio de sensibilidad y especificidad), para dar el mismo peso a ambas clases. El año 2025 queda reservado para prueba. Las proporciones describen la muestra sin ponderar. No permiten atribuir causas ni estimar tasas poblacionales.

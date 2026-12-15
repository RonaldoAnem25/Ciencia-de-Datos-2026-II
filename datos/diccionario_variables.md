# Diccionario de variables

## A. Variables originales utilizadas (ENA, Capítulo 600)

Ver `data/dictionary/Diccionario_CAP600_variables_seleccionadas.xlsx` para las 47 variables y sus etiquetas. Variables de identificación usadas: `ANIO`, `CCDD`, `CCPP`, `CCDI`, `UA`, `RESFIN` (1 completa), `REGION` (1 Costa, 2 Sierra, 3 Selva; 4 no documentado → Costa), `CODIGO` (1 pequeño/mediano, 2 grande), `OMICAP600`.

## B. Los 15 indicadores analíticos (todos binarios: 1 = sí, 0 = no)

| # | Variable | Bloque | Definición | Regla desde el cuestionario | Prevalencia | DE | z si 0 | z si 1 |
|---:|---|---|---|---|---:|---:|---:|---:|
| 1 | `RC_QUEMA` | Residuos de cultivo | Residuos de cultivo: quema | `P601_1` | 18.9 % | 0.391 | -0.48 | 2.07 |
| 2 | `RC_ALIMENTO` | Residuos de cultivo | Residuos de cultivo: alimento animal | `P601_2` | 25.0 % | 0.433 | -0.58 | 1.73 |
| 3 | `RC_BOTA` | Residuos de cultivo | Residuos de cultivo: bota | `P601_3` | 5.8 % | 0.234 | -0.25 | 4.03 |
| 4 | `RC_ABONO` | Residuos de cultivo | Residuos de cultivo: abono | `P601_4` | 27.4 % | 0.446 | -0.61 | 1.63 |
| 5 | `RC_CAMPO` | Residuos de cultivo | Residuos de cultivo: deja en campo | `P601_5` | 64.7 % | 0.478 | -1.35 | 0.74 |
| 6 | `RA_INADEC` | Residuos pecuarios | Residuos pecuarios: quema/entierra/bota | `P602_1 | P602_2 | P602_3` | 16.2 % | 0.368 | -0.44 | 2.28 |
| 7 | `RA_ABONO` | Residuos pecuarios | Residuos pecuarios: abono | `P602_4` | 43.3 % | 0.495 | -0.87 | 1.14 |
| 8 | `RA_COMBUST` | Residuos pecuarios | Residuos pecuarios: combustible | `P602_5` | 6.2 % | 0.242 | -0.26 | 3.88 |
| 9 | `RA_CAMPO` | Residuos pecuarios | Residuos pecuarios: deja en campo | `P602_6` | 31.2 % | 0.463 | -0.67 | 1.49 |
| 10 | `MINA` | Entorno e información | Minería cerca del predio | `P603 = 1` | 6.9 % | 0.253 | -0.27 | 3.69 |
| 11 | `INFO_EST` | Entorno e información | Informado por el Estado | `P604 = 1` | 7.2 % | 0.258 | -0.28 | 3.59 |
| 12 | `ALM_ADEC` | Almacenamiento | Almacén adecuado | `P606_1 | P606_3` | 43.2 % | 0.495 | -0.87 | 1.15 |
| 13 | `ALM_INADEC` | Almacenamiento | Almacén inadecuado | `P606_2 | P606_4` | 51.8 % | 0.500 | -1.04 | 0.96 |
| 14 | `CONOCE_ID` | Trazabilidad y calidad | Conoce identificación de alimentos | `P607 = 1` | 20.0 % | 0.400 | -0.50 | 2.00 |
| 15 | `CERTIF` | Trazabilidad y calidad | Certificación de calidad | `P608 = 1` | 0.6 % | 0.079 | -0.08 | 12.57 |

**Normalización.** Min–max: identidad para binarios (min = 0, max = 1). Puntuación z: `z = (x − media) / DE` (solo análisis de sensibilidad).

## C. Variables auxiliares en los archivos derivados

| Variable | Descripción |
|---|---|
| `ID` | Identificador secuencial reproducible `ENA<año>-<n>` |
| `DEPARTAMENTO` | Nombre normalizado desde `CCDD` (UBIGEO) |
| `REGION` / `REGION_LAB` | Región natural (Costa, Sierra, Selva) |
| `TAMANO` / `TAMANO_LAB` | Tamaño del productor (solo pequeño/mediano en el análisis) |
| `CLUSTER` | 1 = C1 Conservación adecuada · 2 = C2 Baja valorización · 3 = C3 Circular agropecuario |

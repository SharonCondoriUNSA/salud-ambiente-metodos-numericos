# Salud y ambiente en el Perú — Métodos Numéricos

Aplicación de MATLAB Online con interfaz generada por código. Permite explorar diez indicadores peruanos relacionados con salud y contaminación. La app viene con los datos CSV dentro del repositorio: no requiere instalar complementos ni conectarse a internet para ejecutarse.

## Tema del proyecto

**Análisis numérico de indicadores de salud y contaminación del aire en el Perú.**

El proyecto aborda este tema mediante varios indicadores: tabaquismo, exposición a PM2.5, acceso a combustibles limpios para cocinar y emisiones de contaminantes. A cada serie seleccionada se le aplican los seis métodos numéricos del curso. Así, el tema es uno solo y los indicadores son distintas variables que permiten explorarlo.

## Ejecutar en MATLAB Online

1. Abre o clona este repositorio en MATLAB Online.
2. En el panel **Files**, abre `main.m`.
3. Pulsa **Run** o escribe `main` en la Command Window.
4. Selecciona un indicador y un periodo. Ajusta el año de interpolación y el valor objetivo; después pulsa **ANALIZAR DATOS**.
5. Explora las pestañas **Panel de análisis**, **Seis temas numéricos**, **Comparar tendencias**, **Datos del indicador** y **Proyecto y fuentes**.

En **Comparar tendencias**, elige dos indicadores y pulsa **COMPARAR**. La app los convierte a un índice con base 100 en el primer año común para comparar su cambio relativo, sin mezclar sus unidades. En **Datos del indicador** puedes consultar los años y valores exactos del análisis.

La ventana se construye con componentes MATLAB (`uifigure`, menús, campos, tablas y ejes) al ejecutar `main.m`. No hace falta acomodar componentes manualmente en App Designer.

## Finalidad

Explorar la evolución temporal de indicadores de Perú y mostrar, con cálculos explicados, cómo se aplican los seis temas del curso de Métodos Numéricos. La app es educativa: una tendencia o correlación no demuestra que una variable cause otra, y las estimaciones no son pronósticos oficiales.

## Indicadores y datos

Los CSV contienen solo observaciones de Perú y usan las columnas `Year` y `Value`.

| Archivo | Indicador | Periodo disponible | Unidad |
|---|---|---:|---|
| `data/01_tabaquismo_peru.csv` | Prevalencia de uso actual de tabaco en adultos de 15 años o más, estandarizada por edad | 2000–2024 (observaciones publicadas disponibles) | % de adultos |
| `data/02_exposicion_pm25_exterior_peru.csv` | Exposición media anual ponderada por población a PM2.5 en exteriores | 1998–2024 | µg/m³ |
| `data/03_sin_acceso_combustibles_peru.csv` | Población sin acceso a combustibles limpios para cocinar; proxy relacionado con contaminación doméstica | 2000–2024 | % de población |
| `data/04_emisiones_amoniaco_peru.csv` | Emisiones anuales de amoníaco (NH₃) | 1990–2022 | toneladas |
| `data/05_emisiones_carbono_negro_peru.csv` | Emisiones anuales de carbono negro | 1990–2022 | toneladas |
| `data/06_emisiones_monoxido_carbono_peru.csv` | Emisiones anuales de monóxido de carbono (CO) | 1990–2022 | toneladas |
| `data/07_emisiones_oxidos_nitrogeno_peru.csv` | Emisiones anuales de óxidos de nitrógeno (NOₓ) | 1990–2022 | toneladas |
| `data/08_emisiones_covn_peru.csv` | Emisiones anuales de COV no metánicos | 1990–2022 | toneladas |
| `data/09_emisiones_carbono_organico_peru.csv` | Emisiones anuales de carbono orgánico | 1990–2022 | toneladas |
| `data/10_emisiones_dioxido_azufre_peru.csv` | Emisiones anuales de dióxido de azufre (SO₂) | 1990–2022 | toneladas |

El indicador de tabaco incluye tabaco sin humo además de fumar. El indicador doméstico mide acceso a combustibles limpios, no la concentración de contaminantes dentro del hogar ni muertes atribuibles. Las emisiones CEDS son estimaciones de lo liberado por fuentes emisoras; no representan la concentración que respira una persona ni un efecto sanitario medido. Se mantienen como series separadas porque tienen unidades y periodos distintos. La comparación normalizada alinea años por interpolación lineal dentro del periodo compartido; permite contrastar tendencias relativas, no niveles ni causalidad.

La app recibe snapshots de datos descargados de Our World in Data el **4 de diciembre de 2026**. Para emisiones se conservó el tramo 1990–2022; los demás indicadores mantienen las observaciones disponibles de Perú. Para actualizar, descarga los CSV de las páginas enlazadas, filtra `Code = PER`, conserva el año y la columna del indicador, y reemplaza el archivo correspondiente. Mantén los nombres de columnas `Year` y `Value`.

### Fuentes y atribución

- Tabaquismo/uso de tabaco: [Share of adults who smoke or use other tobacco](https://ourworldindata.org/grapher/share-of-adults-who-smoke), OMS – Global Health Observatory, procesado por Our World in Data. [CSV](https://ourworldindata.org/grapher/share-of-adults-who-smoke.csv?v=1&csvType=full&useColumnShortNames=false).
- Contaminación exterior: [Exposure to outdoor air pollution](https://ourworldindata.org/grapher/outdoor-air-pollution-exposure), SatPM del Atmospheric Composition Analysis Group de Washington University, procesado por Our World in Data. [CSV](https://ourworldindata.org/grapher/outdoor-air-pollution-exposure.csv?v=1&csvType=full&useColumnShortNames=false).
- Indicador doméstico: [Share of the population without access to clean fuels for cooking](https://ourworldindata.org/grapher/share-of-the-population-without-access-to-clean-fuels-for-cooking), OMS – Global Health Observatory, procesado por Our World in Data. [CSV](https://ourworldindata.org/grapher/share-of-the-population-without-access-to-clean-fuels-for-cooking.csv?v=1&csvType=full&useColumnShortNames=false).
- Emisiones de NH₃, carbono negro, CO, NOₓ, COV no metánicos, carbono orgánico y SO₂: [Emissions of air pollutants from all sectors](https://ourworldindata.org/grapher/air-pollution), Community Emissions Data System (CEDS), Hoesly et al. (2024), procesado por Our World in Data. [CSV](https://ourworldindata.org/grapher/air-pollution.csv?v=1&csvType=full&useColumnShortNames=false&pollutant=all_pollutants&sector=all_sectors&per_capita=total).

Se atribuye cada fuente a sus proveedores originales y a Our World in Data. Las condiciones de reutilización de datos de terceros también aplican.

## Seis temas numéricos aplicados

1. **Teoría de errores:** residuos del ajuste frente a las observaciones, error absoluto medio (MAE), raíz del error cuadrático medio (RMSE) y error absoluto máximo. Son errores del modelo de ajuste, no márgenes oficiales de incertidumbre del dataset.
2. **Ecuaciones no lineales:** bisección para resolver `p(t) − objetivo = 0` sobre el periodo elegido, donde `p(t)` es el ajuste polinómico.
3. **Ecuaciones algebraicas:** sistema normal de mínimos cuadrados resuelto mediante eliminación gaussiana con pivoteo parcial.
4. **Ajuste de curvas e interpolación:** ajuste polinómico de grado hasta 2 e interpolación lineal en el año elegido. No extrapola fuera del rango de datos.
5. **Integración y derivación numérica:** regla trapezoidal para el área bajo la serie y diferencias finitas para aproximar el cambio anual.
6. **Ecuaciones diferenciales:** Euler explícito integra `dy/dt = f(t)`, usando como `f(t)` la pendiente estimada entre observaciones; se informa el RMSE de la trayectoria reconstruida frente a los datos.

## Autores

- Juan Manuel Cari Quispe
- Joselin Sharon Condori Catunta
- Flor de Liz Velazque Quispe

Curso: Métodos Numéricos · 2026B.

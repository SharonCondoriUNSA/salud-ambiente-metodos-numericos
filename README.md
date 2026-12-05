# Salud y ambiente en el Perú — Métodos Numéricos

Aplicación de MATLAB Online con interfaz generada por código. Permite explorar tres indicadores peruanos relacionados con salud, tabaquismo y contaminación. La app viene con los datos CSV dentro del repositorio: no requiere instalar complementos ni conectarse a internet para ejecutarse.

## Ejecutar en MATLAB Online

1. Abre o clona este repositorio en MATLAB Online.
2. En el panel **Files**, abre `main.m`.
3. Pulsa **Run** o escribe `main` en la Command Window.
4. Selecciona un indicador y un periodo. Ajusta el año de interpolación y el valor objetivo; después pulsa **ANALIZAR DATOS**.
5. Revisa el gráfico en **Panel de análisis**, la tabla en **Seis temas numéricos** y la finalidad, autores y fuentes en **Finalidad y autores**.

La ventana se construye con componentes MATLAB (`uifigure`, menús, campos, tablas y ejes) al ejecutar `main.m`. No hace falta acomodar componentes manualmente en App Designer.

## Finalidad

Explorar la evolución temporal de indicadores de Perú y mostrar, con cálculos explicados, cómo se aplican los seis temas del curso de Métodos Numéricos. La app es educativa: una tendencia o correlación no demuestra que una variable cause otra, y las estimaciones no son pronósticos oficiales.

## Indicadores y datos

Los CSV contienen solo observaciones de Perú y usan las columnas `Year` y `Value`.

| Archivo | Indicador | Periodo disponible | Unidad |
|---|---|---:|---|
| `data/01_tabaquismo_peru.csv` | Prevalencia de uso actual de tabaco en adultos de 15 años o más, estandarizada por edad | 2000–2024 (observaciones publicadas disponibles) | % de adultos |
| `data/02_exposicion_pm25_exterior_peru.csv` | Exposición media anual de la población a PM2.5 | 1990–2023 | µg/m³ |
| `data/03_sin_acceso_combustibles_peru.csv` | Población sin acceso a combustibles limpios para cocinar; proxy relacionado con contaminación doméstica | 2000–2024 | % de población |

El indicador de tabaco incluye tabaco sin humo además de fumar. El indicador doméstico mide acceso a combustibles limpios, no la concentración de contaminantes dentro del hogar ni muertes atribuibles. Se muestran por separado porque tienen unidades y periodos distintos.

La app recibe snapshots de datos descargados de Our World in Data el **4 de diciembre de 2026**. Para actualizar los datos, descarga los CSV completos de las páginas enlazadas, filtra `Code = PER`, conserva el año y la columna del indicador, y reemplaza el archivo correspondiente. Mantén los nombres de columnas `Year` y `Value`.

### Fuentes y atribución

- Tabaquismo/uso de tabaco: [Share of adults who smoke or use other tobacco](https://ourworldindata.org/grapher/share-of-adults-who-smoke), OMS – Global Health Observatory, procesado por Our World in Data. [CSV](https://ourworldindata.org/grapher/share-of-adults-who-smoke.csv?v=1&csvType=full&useColumnShortNames=false).
- Contaminación exterior: [Average annual exposure to PM2.5 air pollution](https://ourworldindata.org/grapher/average-exposure-pm25-pollution), Global Burden of Disease / IHME vía Banco Mundial, procesado por Our World in Data. [CSV](https://ourworldindata.org/grapher/average-exposure-pm25-pollution.csv?v=1&csvType=full&useColumnShortNames=false).
- Indicador doméstico: [Share of the population without access to clean fuels for cooking](https://ourworldindata.org/grapher/share-of-the-population-without-access-to-clean-fuels-for-cooking), OMS – Global Health Observatory, procesado por Our World in Data. [CSV](https://ourworldindata.org/grapher/share-of-the-population-without-access-to-clean-fuels-for-cooking.csv?v=1&csvType=full&useColumnShortNames=false).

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

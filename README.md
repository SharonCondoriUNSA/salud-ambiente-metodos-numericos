# Métodos numéricos aplicados a salud y contaminación en el Perú

## Tema seleccionado

**Análisis numérico de indicadores de salud y contaminación del aire en el Perú.** Es un solo tema de investigación con varios indicadores relacionados. La aplicación analiza cada serie por separado, respeta sus unidades y permite comparar tendencias relativas con índice base 100.

## Qué incluye

- Aplicación MATLAB con selección de indicador y periodo.
- Diez series locales de Perú para ejecutar sin conexión.
- Seis bloques del sílabo aplicados a cada serie seleccionada.
- Pestañas de análisis, métodos, comparación, datos y fuentes.
- Funciones numéricas separadas de la interfaz en `src/`.

| Indicador | Periodo | Unidad | Interpretación |
| --- | --- | --- | --- |
| Uso de tabaco en adultos | 2000–2024, observaciones disponibles | % de adultos | Incluye tabaco sin humo además de fumar. |
| Exposición exterior a PM2.5 | 1998–2024 | µg/m³ | Promedio anual ponderado por población. |
| Sin acceso a combustibles limpios para cocinar | 2000–2024 | % de población | Proxy relacionado con contaminación doméstica; no mide concentración dentro del hogar. |
| NH₃, carbono negro, CO, NOₓ, COV no metánicos, carbono orgánico y SO₂ | 1990–2022 | toneladas | Emisiones estimadas; no equivalen a la concentración respirada ni a un efecto sanitario. |

Los CSV usan las columnas `Year` y `Value`. Son copias descargadas de Our World in Data el 4 de diciembre de 2026.

## Correspondencia con el trabajo

| Lo que pide la consigna | Cómo se refleja en el código |
| --- | --- |
| Programa MATLAB | `main.m` crea la interfaz; `src/` contiene los métodos. |
| Un tema seleccionado | Tema común de salud y contaminación ambiental en Perú; los indicadores son variables separadas del mismo tema. |
| Al menos cinco temas del curso | Se aplican seis bloques del sílabo en cada indicador. |
| Código fuente | Incluido en `main.m`, `src/` y `data/`. |

La consigna también pide trabajo escrito y presentación. Este paquete cubre el código fuente, tal como se acordó para esta etapa; esos dos entregables quedan pendientes.

## Métodos numéricos

| Bloque del sílabo | Implementación | Archivo |
| --- | --- | --- |
| Teoría de errores | Residuales del ajuste; MAE, RMSE y error absoluto máximo. No son incertidumbre oficial de los datos. | `src/analyzeSeries.m` |
| Ecuaciones no lineales | Método de bisección para encontrar cruces del ajuste cuadrático con un objetivo dentro del intervalo observado. | `src/bisectionRoot.m` |
| Ecuaciones algebraicas | Sistema normal de mínimos cuadrados, resuelto con eliminación gaussiana y pivoteo parcial. | `src/gaussianSolve.m` |
| Ajuste e interpolación | Ajuste cuadrático e interpolación local de Lagrange con hasta tres observaciones cercanas. | `src/analyzeSeries.m`, `src/lagrangeValueDerivative.m` |
| Integración y derivación | Trapecio compuesto; Simpson cuando la malla es uniforme; diferencias finitas y derivada de Lagrange. | `src/integrateSeries.m`, `src/finiteDifference.m`, `src/lagrangeValueDerivative.m` |
| Ecuaciones diferenciales | Modelo empírico `y' = a + b y` integrado con Euler explícito; no es un pronóstico ni prueba causalidad. | `src/fitOdeEuler.m` |

## Ejecutar en MATLAB Online

1. Sube el ZIP a MATLAB Drive y extráelo en una carpeta nueva, o clona el repositorio.
2. Abre la carpeta que contiene `main.m`, `data/` y `src/`.
3. Abre `main.m` y pulsa **Run**, o escribe `main` en la Command Window.
4. Elige un indicador, ajusta el periodo y pulsa **ANALIZAR DATOS**. El contador y el resumen confirman la ejecución; la gráfica, la tabla de métodos y la tabla de datos se actualizan.
5. En **Comparar tendencias**, selecciona dos series. La app normaliza cada una a base 100 en el primer año compartido; compara cambios relativos, no niveles ni causalidad.

No requiere toolboxes adicionales ni acceso a internet en tiempo de ejecución.

## Alcances y límites

- La consigna menciona plomo, tabaquismo y contaminación exterior e interior. Esta aplicación representa tabaquismo, contaminación exterior, un proxy doméstico y emisiones. No incluye una serie de plomo para Perú.
- La serie de concentración de plomo en sangre adulta disponible en Our World in Data solo presenta 2019 y no incluye Perú. Por eso no se inventa una tendencia peruana ni se extrapola una serie inexistente. Si el docente exige plomo, soliciten una fuente peruana alternativa y citen sus condiciones de uso.
- El acceso a combustibles limpios es un indicador indirecto de contaminación interior. Las emisiones no son exposición personal. Ninguna correlación o tendencia de la app demuestra causalidad.
- La comparación entre indicadores usa índice base 100 dentro de los años comunes; no mezcla sus unidades.
- Antes de entregar, completen los integrantes y códigos del grupo en la carátula. El DOCX indica grupo de cinco, mientras que el sílabo limita a cuatro los grupos de una actividad de investigación formativa; confirmen con el docente qué regla aplica al trabajo final.

## Fuentes y atribución

- Tabaco: [Our World in Data — Share of adults who smoke or use other tobacco](https://ourworldindata.org/grapher/share-of-adults-who-smoke), con datos de OMS.
- PM2.5 exterior: [Our World in Data — Exposure to outdoor air pollution](https://ourworldindata.org/grapher/outdoor-air-pollution-exposure), basado en SatPM del Atmospheric Composition Analysis Group de Washington University.
- Combustibles limpios: [Our World in Data — Share of the population without access to clean fuels for cooking](https://ourworldindata.org/grapher/share-of-the-population-without-access-to-clean-fuels-for-cooking), con datos de OMS.
- Emisiones: [Our World in Data — Emissions of air pollutants from all sectors](https://ourworldindata.org/grapher/air-pollution), basado en CEDS.

Se conservan las fuentes originales y Our World in Data en la atribución. Revisa licencias y citas de los proveedores al reutilizar los CSV.

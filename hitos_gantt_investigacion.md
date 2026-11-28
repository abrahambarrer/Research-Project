# Hitos del desarrollo del proyecto de investigación

Este diagrama se elaboró a partir de los commits del repositorio y de las fechas de seguimiento con asesoría proporcionadas. Las actividades se agrupan por entregables y el **4 de diciembre** marca el cierre del periodo de desarrollo considerado; no representa la presentación de seminario ni, necesariamente, la entrega final del proyecto.

```mermaid
gantt
    title Desarrollo del proyecto de investigación
    dateFormat  YYYY-MM-DD
    axisFormat  %d/%m
    todayMarker off

    section Planteamiento
    Inicio del proyecto y planeación inicial           :h0, 2026-09-01, 2026-09-14
    Reunión con asesor de investigación               :milestone, a1, 2026-09-15, 0d
    Ajuste del planteamiento, preguntas y objetivos   :h2, 2026-09-16, 2026-09-20
    Justificación y diseño de investigación           :h3, 2026-09-20, 2026-09-21
    Fundamentación teórica y fuentes                  :h4, 2026-09-28, 2026-09-28
    Desarrollo y seguimiento del anteproyecto         :h5, 2026-09-29, 2026-10-12
    Reunión con asesor de investigación               :milestone, a2, 2026-10-12, 0d
    Vertebración del marco teórico                    :milestone, h6, 2026-10-13, 0d

    section Revisión sistemática de literatura (RSL)
    Definición de motores, términos y criterios       :milestone, r1, 2026-10-17, 0d
    Etapa 1 de la revisión sistemática                :r2, 2026-10-18, 2026-10-20
    Etapa 2 de la revisión sistemática                :r3, 2026-10-20, 2026-11-05
    Reunión con asesor de investigación               :milestone, a3, 2026-11-05, 0d
    Etapa 3 de la revisión sistemática                :r4, 2026-11-05, 2026-11-07
    Evaluación de la calidad                           :r5, 2026-11-07, 2026-11-09
    Análisis de datos                                  :milestone, r6, 2026-11-09, 0d
    Redacción de resultados, conclusiones y recomendaciones :r7, 2026-11-12, 2026-11-14

    section Integración y revisión del anteproyecto
    Redacción del marco teórico                        :h7, 2026-11-14, 2026-11-26
    Presentación en seminario                          :milestone, s1, 2026-11-20, 0d
    Redacción de antecedentes                          :milestone, h8, 2026-11-27, 0d
    Redacción de resumen, técnica y unidad de análisis :milestone, h9, 2026-11-28, 0d
    Entrega de documento                               :milestone, h10, 2026-12-04, 0d
```

## Relación de hitos con los commits

| Fecha | Hito | Evidencia en commits |
|---|---|---|
| 1--14 sep. | Inicio, planeación y organización inicial del proyecto | Fecha de inicio proporcionada |
| 15 sep. | Primera revisión del anteproyecto | `4dc341c` |
| 15 sep. | Reunión con asesor de investigación | Fecha proporcionada |
| 16--21 sep. | Mejora del planteamiento, preguntas, objetivos, justificación y diseño | `a45a263`, `fdc9fce`, `77bbf59`, `8e6633f` |
| 28 sep. | Incorporación de fuentes y del índice teórico | `2a890ca`, `5c186f4` |
| 12 oct. | Reunión con asesor de investigación | Fecha proporcionada |
| 13 oct. | Vertebración del marco teórico | Fecha proporcionada |
| 17 oct. | Definición de motores y términos de búsqueda; criterios de inclusión y exclusión | Fecha proporcionada |
| 18 oct. | Etapa 1 de la revisión sistemática de literatura | Fecha proporcionada |
| 20 oct. | Etapa 2 de la revisión sistemática de literatura | Fecha proporcionada |
| 5 nov. | Reunión con asesor de investigación | Fecha proporcionada |
| 5 nov. | Etapa 3 de la revisión sistemática de literatura | Fecha proporcionada |
| 7 nov. | Evaluación de la calidad | Fecha proporcionada |
| 9 nov. | Análisis de datos | Fecha proporcionada; relacionado con `f170c3b` |
| 12 nov. | Redacción de resultados, conclusiones y recomendaciones | Fecha proporcionada; relacionado con `cdd8a96` |
| 14--26 nov. | Redacción del marco teórico | Fecha proporcionada; culmina en `5e4cf9f` |
| 20 nov. | Presentación en seminario | Fecha proporcionada; no corresponde a la entrega final |
| 27 nov. | Redacción de antecedentes | Fecha proporcionada |
| 28 nov. | Redacción de resumen, técnica y unidad de análisis | Fecha proporcionada |

> Nota: el repositorio no registra commits posteriores al 26 de noviembre. El 4 de diciembre se incluye únicamente como fecha de cierre del periodo solicitada. La presentación en seminario del 20 de noviembre se registra como un hito independiente, no como entrega final.

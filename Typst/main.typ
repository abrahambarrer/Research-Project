#let formato_apa(
  titulo: "",
  autor: "",
  afiliacion: "",
  curso: "",
  instructor: "",
  fecha: "",
  cuerpo,
) = {
  // 1. Configuración de página inicial (Sin número de página para Portada e Índice)
  set page(
    paper: "us-letter",
    margin: 1in,
  )

  // 2. Configuración de texto
  set text(
    font: "Times New Roman",
    size: 12pt,
    lang: "es",
  )

  // 3. Configuración de párrafo
  set par(
    leading: 9pt,
    first-line-indent: 0.5in,
    justify: true,
  )

  // 4. Configuración de Títulos

  show heading: set block(above: 24pt, below: 15pt)

  show heading: it => {
    set text(font: "Gill Sans MT", size: 15pt, weight: "bold")
    set align(left)
    it
  }

  set enum(spacing: 1.5em)

  // --- PORTADA ---
  // --- PORTADA INSTITUCIONAL (UV) ---

  // 1. Gráfico inferior izquierdo (Ignoramos los márgenes con dx y dy)
  place(bottom + left, dx: -1in, dy: 1in)[
    // Descomenta la siguiente línea cuando tengas tu imagen lista:
    #image("../images/background.png", width: 4.5in)
  ]

  // 2. Contenido alineado a la derecha
  align(right)[

    // Logotipo UV
    #image("../images/logo_uv.png", width: 1in)

    // Encabezado
    #text(font: "Gill Sans MT", size: 14pt, weight: "bold")[Universidad Veracruzana] \
    // Línea separadora adaptada al texto
    #align(right)[#line(length: 150pt, stroke: 0.7pt)]
    #text(font: "Gill Sans MT", size: 10pt, weight: "bold")[Facultad de Contaduría y Administración] \
    #text(font: "Gill Sans MT", size: 10pt, weight: "bold")[Región Coatzacoalcos-Minatitlán] \

    #v(2em)

    // Programa educativo
    #text(font: "Gill Sans MT", size: 12pt, weight: "bold")[Programa educativo] \
    #text(font: "Gill Sans MT", size: 11pt, fill: rgb("#777777"))[Ingeniería de Software] \

    // Experiencia Educativa
    #text(font: "Gill Sans MT", size: 12pt, weight: "bold")[Experiencia Educativa] \
    #text(font: "Gill Sans MT", size: 11pt, fill: rgb("#777777"))[#curso] \

    #v(3em)

    // Título
    #text(font: "Gill Sans MT", size: 16pt, weight: "bold")[Anteproyecto de Investigación] \
    #v(0.5em)
    #text(font: "Gill Sans MT", size: 13pt, fill: rgb("#777777"))[#titulo] \

    #v(4em)

    // Presentan
    #text(font: "Gill Sans MT", size: 10pt, weight: "bold")[Presentan:] \
    #text(font: "Gill Sans MT", size: 11pt, weight: "bold", fill: rgb("#777777"))[#autor] \

    #v(2em)

    // Grupo
    #text(font: "Gill Sans MT", size: 10pt, weight: "bold")[Grupo:] \
    #text(font: "Gill Sans MT", size: 11pt, fill: rgb("#777777"))[LIS-701] \

    #v(2em)

    // Docente
    #text(font: "Gill Sans MT", size: 10pt, weight: "bold")[Docente:] \
    #text(font: "Gill Sans MT", size: 11pt, fill: rgb("#777777"))[#instructor] \

    #v(4em)

    // Fecha y Lema
    #text(font: "Gill Sans MT", size: 10pt)[Coatzacoalcos, Ver., #text(fill: rgb("#777777"))[#fecha]] \
    #v(1em)
    #text(font: "Gill Sans MT", size: 10pt)[“Lis de Veracruz: Arte, Ciencia, Luz”]
  ]

  // Salto de página sin el símbolo #
  pagebreak()

  // --- ÍNDICE ---
  // También sin el símbolo #
  outline(
    title: "Índice",
    indent: auto,
  )

  pagebreak()

  // --- ÍNDICE DE FIGURAS ---

  outline(
    title: [Índice de Tablas y Figuras],
    target: figure,
  )

  // --- CONFIGURACIÓN DEL CONTENIDO PRINCIPAL ---
  // A partir de aquí encendemos el encabezado.
  set page(
    header: context align(right)[#counter(page).display()],
  )

  // Inyectamos el texto del documento
  cuerpo
}

// ==========================================
// APLICACIÓN DE LA PLANTILLA Y TU CONTENIDO
// ==========================================

#show: formato_apa.with(
  titulo: "Ciclo de Vida, Marcos de Trabajo y Prácticas de la Ingeniería de Software en la era de la IA",
  autor: "Abraham Giovani Barrera Torres",
  afiliacion: "Facultad de Contaduría y Administración, Universidad Veracruzana",
  curso: "Proyecto Guiado",
  instructor: "Dra. Ma. Teresa de la Luz Sainz Barajas",
  fecha: "26 de noviembre de 2026",
)

// Primeros títulos sin numeración
#set heading(numbering: none)

= Resumen

La integración de agentes de codificación y modelos de inteligencia artificial generativa transformó la forma en que se planifican, diseñan, construyen y validan los proyectos de software. Ante este cambio de paradigma, resulta necesario reconocer las prácticas, metodologías y competencias que se requieren de los ingenieros de software, así como los criterios que deben orientar su formación académica. El objetivo de la investigación consiste en analizar las prácticas de diseño arquitectónico, las dinámicas de comunicación y colaboración, las metodologías de trabajo, la estructura del ciclo de vida y las prácticas de validación de la calidad en el desarrollo de software asistido por IA.

El estudio tiene un enfoque descriptivo, cualitativo, no experimental y de temporalidad transversal. Se empleó la técnica de Revisión Sistemática de la Literatura (RSL), conforme a las directrices de Kitchenham y Charters. Se aplicaron cinco cadenas de búsqueda, una por cada pregunta de investigación, en las bases de datos IEEE, ACM Digital Library, Scopus, ScienceDirect y arXiv, para el periodo 2020-2026. De 58,055 registros recuperados, un proceso de selección en tres etapas con criterios de inclusión y exclusión permitió identificar 30 estudios, cuya calidad se evaluó mediante un cuestionario de 12 preguntas para una selección final de 20 artículos.

Los hallazgos indican que la IA actúa como facilitador del diseño de alto nivel, siempre que el ingeniero guíe el proceso y especifique con precisión. Metodologías emergentes como Command Coding, CICAP y Specification-Driven Development han reducido el tiempo de desarrollo en hasta 60%. El ciclo de vida se extiende hacia una etapa previa de ideación y se apoya en la IA en cada fase. Los equipos tienden a reducirse y a delegar las tareas rutinarias a la IA, y la calidad del código se asegura mediante una validación en múltiples capas.

= Palabras clave

Software Engineering, Artificial Intelligence, Vibe Coding, Software Architecture, Soft Skills, Agile Methodology, Software Development Life Cycle, AI-Generated Code, Code Quality
// ==========================================
// ENCENDEMOS LA NUMERACIÓN PARA EL RESTO DEL TEXTO
// ==========================================
#set heading(numbering: "1.1.")
#counter(heading).update(0) // Reiniciamos el contador a 0. El próximo será el 1.

#pagebreak()

= Situación problemática y problema de investigación

Desde sus inicios en 1968 en la OTAN, los modos y técnicas de hacer Software han evolucionado 
debido a la investigación de nuevos métodos y sobre todo a las tecnologías e infraestructura
de cómputo. También es cierto que hay principios que permanecen vigentes y que fundamentan
el enfoque sistemático del desarrollo. Para #cite(<11645215>, form: "prose"), la abstracción,
el refinamiento sucesivo, divide y vencerás, y, a favor de hacer software para el ciudadano común,
la integración de los resultados de investigación científica en software interdisciplinar (Internet de las Cosas, algoritmos genéticos, etc.). Es así como la Ingeniería de Software ha tenido cambios constantes que se han dirigido desde un enfoque en el hardware hacia una visión centrada en el usuario. El software ya no es solamente un sistema de uso científico o ingenieril,
sino que se ha convertido en un producto de uso cotidiano accesible para el público general.

Por otro lado, la historia de la inteligencia artificial como disciplina también ha tenido avances
cada vez más rápidos en los campos de deep learning y redes neuronales profundas. Pero fue en el
año de 2024 cuando aumentaron las herramientas y tecnologías potenciadas por asistentes de codificación que el uso de inteligencia artificial en el desarrollo de software cobró relevancia. Los agentes de IA ya eran capaces de interactuar con herramientas de terceros, realizar búsquedas en la web, y actuar sobre el entorno digital, dejando de ser una herramienta secundaria a un componente activo en el desarrollo. Para 2025, el científico Andrej Karpathy hizo uso del concepto de “Vibe Coding” para referirse a la generación de código mediante lenguaje natural.

Como ingeniería, siempre ha sido de interés el aumentar la eficiencia en el desarrollo de proyectos. Primariamente, las dinámicas en los equipos de trabajo, los procesos y metodologías como Scrum han agilizado los tiempos de los proyectos, pero el uso de inteligencia artificial ha mejorado considerablemente el ritmo de trabajo. #cite(<11404330>, form: "prose") señalan que se han observado tiempos de desarrollo que se reducen de meses a semanas o días al examinar los resultados del vibe coding en proyectos reales.
Los equipos de trabajo pueden dedicar más tiempo a la innovación, prototipos y lógica de negocio
debido a la automatización de generación de código.

Frente a esta situación, quienes ignoran el uso de la inteligencia artificial se encuentran en posición de desventaja para hacer frente a las necesidades del desarrollo moderno, que exige tiempos y dinámicas más rápidas. Si el vibe coding resulta ahora indispensable para el desarrollo, entonces el problema es reconocer las nuevas prácticas, habilidades, procesos y metodologías que respondan eficientemente a las tendencias actuales.

A partir de esta transición del desarrollo tradicional hacia un modelo fundamentado en
la orquestación mediante agentes autónomos de inteligencia artificial, surge la necesidad
de replantear los principios actuales de la disciplina. Este trabajo pretende determinar cuáles son las metodologías, prácticas de ingeniería de software y dinámicas de colaboración, comunicación y pensamiento crítico que garantizen la efectividad operativa del desarrollo.

#pagebreak()

= Revisión teórica

#set enum(numbering: "1.1.", full: true)

En este apartado se reúne el contexto del problema y el abordamiento de los resultados de la investigación.

== Antecedentes y avances de la integración de IA en el desarrollo de software

Esta sección sirve como introducción. para los temas correspondientes a las preguntas de investigación cuyos ámbitos se enfocan en 5 aspectos del desarrollo de software actual: la estructuración del ciclo de vida, la propuesta de nuevos marcos de trabajo, la generación de arquitectura y toma de decisiones con IA, las dinámicas de colaboración, comunicación y pensamiento crítico y la mitigación de riesgos del código generado.

=== Antecedentes de la IA.

#cite(<historical>, form: "prose") explican que el desarrollo de inteligencia artificial es un campo que data desde el siglo pasado. Fue en la Conferencia de Dartmouth donde el cienfítico John MacCarthy hizo uso por primera vez del término IA. A partir de ese momento se han conseguido importantes avances en el campo.

Primero se puede distinguir el enfoque basado en reglas. Los primeros sistemas de entre 1950 a 1960 tenían como fundamento la lógica formal, la representación simbólica de enunciados y la deducción de los valores de verdad en la estructura de las proposiciones. Posteriormente, el siguiente enfoque fueron los sistemas expertos, puestos en escena en los años 1970 a 1980, que consistían en programas especializados que pretendían emular el experticio y dominio humanos en un área específica. Los sistemas expertos podían estar basados en reglas pero también admitían otros métodos como la lógica difusa o métodos bayesianos. 

Pese a los avances, hubo otro periodo en la historia de la IA conocido como estancamiento. El nombre deriva de una recesión en la investigación debido a la pérdida de interés y falta de financiamiento, además de que la capacidad de cómputo no era tan avanzada para soportar los modelos teóricos que investigaban los científicos de la computación. Esto dejó de ser una limitante desde finales de los años 90, y no ha dejado de acelerar. Las computadoras actuales tienen mayores capacidades para el procesamiento de cantidades enormes de datos, y, junto con el surgimiento de la computación en la nube, se ha impulsado los nuevas ideas del aprnedizaje estadístico o Machine Learning y el desarrollo de redes neuronales profundas o Deep Learning. En los últimos años, a partir de 2020 se han popularizado de manera exponencial los modelos de lenguaje y agentes por medio de chatbots, que en la práctica se han inmiscuido en la vida diaria de las personas. En el ámbito educativo, se han relegado los primeros enfoques basados en lógica y se ha priorizado la enseñanza del machine learning y deep learning en virtud de sus aplicaciones.

=== Generación de código con modelos de lenguaje

Considerando los avances descritos en la sección anterior, los modelos de lenguaje han resultado altamente efectivos para las tareas lógico-matemáticas, destacando la programación. Aunque inicialmente los LLMs resultaban meras herramientas secundarias se han ido entrenando con código fuente de plataformas como GitHub y han alcanzado un valor relevante para la industria del desarrollo de software de tal forma que los desarrolladres se encuentran en una posición de aprender necesariamente cómo integrar la IA en su trabajo.

Para #cite(<survey>, form: "prose"), se pueden identificar las siguientes clasificaciones de los modelos de lenguaje según su arquitectura:

1. *Modelos encoder*: esta categoría encierra modelos preparados principalmente para la comprensión de tareas de programación, predicción del tipado, recuperación de código (encontrar patrones o escribir documentación) y la detección de piezas de código similares para favorecer la refactorización, reducir la deuda técnica o la detección de plagio. En general, se tratan de tareas de comprensión.

2. *Modelos decoder*: los modelos de decoder se destacan en la generación de código, la conversión de código entre distintos lenguajes de programación sin alterar la lógica y la refactorización de código a menos líneas. Estas son tareas de generación de código.

3. *Modelos encoder-decoder*: como su nombre indica, estos modelos integran las capacidades de encoder y decoder en un mismo modelo. Son buenos para la comprensión como para la generación de código fuente.

Más allá de las clasificaciones de modelos y sus capacidades, todos siguen un proceso en común para abordar el problema. Primero se analiza y se descompone la entrada, o prompt, del usuario y se recuperan patrones de código que coincidan con lo solicitado. Posteriormente se utilizan estas piezas para formar un solo componente de código como respuesta del LLM.

Para la optimización en la generación de contenido, los modelos de lenguaje se sirven de técnicas como el fine-tuning, el prompt engineering o el aprendizaje por refuerzo, o sea, se recibe una recompensa en base a la calidad de la respuesta y el modelo busca maximizar esa puntuación con base en compiladores e interpretes.

=== Agentes autónomos y vibe coding.

Los modelos de lenguaje se utlizan por medio de chatbots donde el usuario se comunica con la IA utilizando lenguaje natural. Es de esta manera que han surgido dos estilos de desarrollo que involucra el uso de IA generativa, cada estilo con un distinto nivel de autonomía y conn diferentes responsabilidades para el desarrollador @sapkota2025vibecodingvsagentic:

1. *Vibe coding*: #cite(<feng2026visionarylookviberesearching>, form: "prose") ha definido el vibe coding como la práctica en la que un usuario envía descripciones de metas en lenguaje natural con la intención de permitir al modelo la generación de código. Los siguientes pasos del vibe coding son iteraciones a modo de conversación. La revisión línea por línea queda a decisión del usuario que, con su conocimiento, puede ser más o menos minucioso dependiendo de la dificultad de la tarea y así asegurar la calidad y cumplimiento de los objetivos. Es por eso que algunos desarrolladores eligen utilizarlo para el prototipado, exploración creativa o para construir interfaces de usuario.

2. *Agentes Autónomos*: el concepto de agentes no es nuevo, pero es el más relevante actualmente en el desarrollo. Los agentes son entidades autónomas que funcionan por medio de objetivos (el desarrollador establece objetivos de alto nivel) que es capaz de descomponer en subtareas, utilizar herramientas a su disposición, ejecutar pruebas en entornos aislados y corregir sus errores en el camino. Esto es lo que se conoce como la anatomía del agente. Los modelos actuales permiten generar piezas de código complejas por medio de razonamiento avanzado lo cual ha impactado en el desarrollo de software actual.

Ambos estilos influyen en la cognición del desarrollador, y más importante aún, en el resultado final de los proyectos de software.

=== Panorama actual de la adopción y tendencias del uso de IA en la industria del software.

La adopción de IA generativa en la industria del software ha aumentado de manera importante, y sus efectos en los desarrolladores y proyectos de software han empezado a estudiarse para determinar mejores estrategias y resultados de la IA generativa. Algunas de tales observaciones se exploran en las siguientes secciones. 

Teniendo en cuenta el ciclo de vida del software, #cite(<Tabarsi_2026>, form: "prose") ha declarado que la medida de uso de la IA es variable a lo largo de sus etapas:
      
1. *Requisitos*: la etapa de requisitos tiene un menor uso de IA, aunque como se verá en algunas propuestas de metodologías, la documentación del proyecto sea prioritaria ya que los modelos se sirven de las especificaciones para sus resultados.
2. *Diseño*: el diseño corresponde a las decisiones importantes sobre la arquitectura de un sistema. Esta etapa tiende a unificarse con los requisitos y planeación. Cuando se trata de cuestiones críticas los desarrolladores con mayor conocimiento prefieren decidir a juicio propio y en algunos casos mediante métodos que utilizan la IA como asistente.
3. *Implementación:* es la etapa con mayor uso de IA generativa dado las capacidades de generación de código. Tanto los desarrolladores junior como sénior delegan la codificación a los agentes, pero por razones opuestas. Un desarrollador experto la utiliza para ahorrar tiempo en tareas repetitivas, mientras que los junior la utilizar para cubrir su deuda de conocimiento. Para obtener mejores resultados las estrategias propuestas han sido desarrolladas desde el prompt engineering al harness engineering.
4. *Pruebas y revisión de código*: el tema de las pruebas se ha vuelto más importante dado que el código generado por IA puede contener errores, y mientras se desplaza la integración de IA a las etapas tempranas del ciclo de vida, diferentes pruebas también han de ser implementadas para asegurar la calidad. Algunos ingenieros deciden delegar a la IA la escritura de pruebas unitarias de manera automática.
5. *Debugging, refactorización y documentación*: la refactorización y correción de código se ha vuelto más común, pero también depende de la minuciosidad del usuario. La refactorización puede ser manual o mediante solicitudes a los LLMs.

Para #cite(<11499432>, form: "prose"), existe una etapa anterior a la de requisitos: la ideación. Se trata de usar la IA para identificar ideas de negocio, incluso elegir los modelos de IA que son convenientes para el proyecto en cuestión y poner a prueba los prompts y sus resultados. Las etapas siguientes se apegan al modelo tradicional: requisitos, desarrollo, pruebas y validación. Posteriormente, ocurre otro apartado denominado \"Operación\", que consiste en el despligue, monitoreo y la evaluación del tiempo de ejecución y posiblemente la mejora del sistema. Para este autor, siempre es posible regresar a cada apartado descrito anteriormente.

=== Riesgos y limitaciones del desarrollo asistido por IA.

La integración de IA en el desarrollo de software trae beneficios visibles en cuanto a tiempo y cobertura de conocimiento. Sin embargo, también es importante resaltar cuáles son los posibles inconvenientes de un uso inadecuado de estas herramientas. Algunos de estos riesgos son:

1. *Deuda técnica y deuda cognitiva*: la deuda técnica ya es un aspecto de riesgo en cualquier proyecto de software. Los agentes de desarrollo pueden generar piezas de código inecesarias o código duplicado bajo una mala dirección. Sin embargo, ahora también se tiene el riesgo de que los desarrolladores caigan en una deuda cognitiva, o sea, la brecha de aprendizaje que puede existir cuando se acepta sin revisión el código generado. Este riesgo es muy común entre los desarrolladores con menor experiencia, puesto que completan actividades para las cuales no están preparados con el costo de ampliar más su desconocimiento en etapas avanzadas del proyecto, dificultando el mantenimiento o refactorización frente a decisiones tardías.

2. *Mayor tasa de errores*: así como se genera código de manera instantánea y de manera acelerada, también ha crecido la aparición de errores y bugs en comparación que el código escrito por humanos. Han incrementado los errores de lógica e incluso de legibilidad, así como omisiones en el manejo de excepciones. En otros casos donde se ha puesto a prueba el código generado con pruebas unitarios, se han contemplado después comportamientos no esperados. Este riesgo demuestra que se requiere una revisión humana previo a las pruebas unitarias antes de aceptar el código.

3. *Vulnerabilidades*: los errores no solo se limitan a las funcionalidades esperadas del sistema, sino que también se extienden del lado de la ciberseguridad. Existe el riesgo de que los desarrolladores dejen de lado las prácticas de desarrollo de software seguro cuando confían todos los resultados generados por la IA. Entonces, pueden encontrarse vulnerabilidades en un sistema que no contempla las prácticas de software seguro, siendo propenso a posibles ataques en un ambiente de producción. Esto podría desembocar en pérdidas de información, dinero, prestigio, etc.

4. *Atrofia de habilidades y caída del aseguramiento de la calidad*: cuando se dejan de lado las prácticas de verificación, los desarrolladores caen en un uso inadecuado de la IA generativa. Se corre el riesgo de una nueva generación de desarrolladores que confíen todas sus actividades a un modelo de lenguaje, lo cual conlleva una crisis en las habilidades de ingeniería y creatividad humanos, las cuales son importantes para los proyectos de software que demanda la industria actual.

5. *Riesgos legales*: además de los riesgos técnicos en los desarrolladores, existen cuestiones relacionadas con la propiedad intelectual del software. Si un sistema ha sido creado con código generado por inteligencia artificial, entonces la autoría puede quedar puesta en duda. También existe el debate las licencias de código abierto y si resulta lícito que los datos sea untilizados para entrenar y mejorar los modelos de lenguaje.

== Habilidades blandas en el desarrollo de software.

En esta sección se afirma que la integración de de IA no solo impacta a nivel técnico en un proyecto, sino que también influye en las habilidades blandas de los desarrolaldores. Se describe particularmente tres aspectos: la comunicación técnica (prompts), el trabajo colaborativo y el pensamiento crítico.

=== Ingeniería de prompts efectiva para el desarrollo de software.

El primer aspecto de las habilidades blandas que es influido por el uso de IA en un proyecto es la comunicación. Como indican #cite(<khojah2024humantohumanhumantobotconversationssoftware>, form: "prose"), cuando se trata de la colaboración entre desarrolladores humanos, existe un contexto explícito (definido por la documentación) e implícito (los comportamientos personales de cada miembro del equipo, ambiente laboral, etc.) que se encuentra de por medio en el proyecto. Por otro lado, la comunicación entre humano-LLM debe establecer el contexto para poder desempañarse de manera eficiente en el proceso de trabajo. De ahí el surgimiento del prompt engineering y harness engineering. La calidad de los resultados dependen no solo del conocimiento técnico inherente del desarrollador, sino de su capacidad para comunicarlo y personalizar un agente para el proyecto.

=== Trabajo colaborativo en el desarrollo de software con IA.

Además de la comunicación humano-LLM, la IA también influye en la interacción entre integrantes del equipo. #cite(<11363384>, form: "prose") declara que los desarrolladores Sénior prefieren que los desarrolladores novatos utilicen IA para responder preguntas triviales o rutinarias, y reservar las preguntas que requieren discusión y múltiples puntos de vista bajo la guía humana. Ante esto, los novatos declaran que esta dinámica resulta cómoda cuando se trata de preguntas que les apena consultar con los superiores. En este sentido, es importante la habilidad de delegar preguntas a la IA generativa para mantener la concentración en las tareas inmediatas y el ritmo de trabajo. Como resultado, se reportó un 59% de mejoría en los tiempos de las actividades y además algunos desarrolladores dicen haber incrementado la confianza en las soluciones.

Estas dinámicas también se observan en el trabajo en parejas (pair-programming). En este caso #cite(label("10.1145/3803437.3806702"), form: "prose") dice que en esta modalidad de trabajo, se han encontrado tres patrones diferentes del uso de LLMs en las actividades. Los pares pueden elegir trabajar con un LLM compartido donde un desarrollador dirige y escribe los prompts y el segundo contribuye a construir y revisar la respuesta. La segunda forma de trabajo es utilizar dos instancias de LLM para una misma actividad; este enfoque permite explorar las capacidades no determinísticas de la IA pero puede causar problemas de desviación de contexto. Adicionalmente, los desarrolladores pueden separar las actividades en subactividades para cada quien trabajar en su propia instancia; este modo de trabajo requiere mayor coordinación para asegurar la coherencia.

Así también, la colaboración se extiende al revisar la integración de código mediante pull requests. A este respecto, #cite(<Cynthia_2026>, form: "prose") indica que se ha encontrado que los desarrolladores principales tienden a priorizar soluciones alternativas frente a los problemas relacionados con código generado mientras que los desarrolladores secundarios se enfocan en la organización del código.

=== Desarrollo del pensamiento crítico con asistentes de desarrollo.

La aceptación de código no debe ser una cuestión trivial, requiere una revisión crítica sobre los resultados de la IA. #cite(label("10.1145/3808120"), form: "prose") afirman que aumenta el escepticismo de los desarrolladores con el uso de código generado por IA. Prefieren utilizar sólo porciones de código y escribir el resto manualmente porque es más fácil la verificación posterior. Esto es particularmente útil si se tiene en cuenta que previene la acumulación de errores, que podría desembocar en costos mayores de tiempo, dinero y esfuerzos en etapas avanzadas de un proyecto.

== Marco actual del proceso de desarrollo de software y competencias técnicas impulsados por IA.

Esta sección expone la propuesta de algunos autores en cuanto a metodologías se refiere, además de la revisión del ciclo de vida y los cambios en los roles de trabajo cuando se integra IA en el desarrollo de un proyecto. Siendo así, es posible ver que los componentes internos de los marcos de trabajo y las etapas del ciclo de vida pueden ser transformados y requieren atención las investigaciones en este ámbito.

=== Ciclo de vida en el desarrollo de software asistido por IA.

#cite(<11052848>, form: "prose") hace una aportación sobre las perspectivas del ciclo de vida en el panorama actual, y afirma que se puede estructurar en 4 fases integradas: la planificación y diseño que incluye la recolección de requisitos, arquitectura y prototipado; la implementación que abarca autocodificación, depuración y control de precisión; las pruebas generadas con IA y el despliegue y optimización que incluye la configuración de pipelines CI/CD, monitoreo e ingeniería financiar para gestionar costos computacionales.

=== Metodologías ágiles potenciadas con agentes de IA.

Para llevar a cabo las etapas del ciclo de vida, se han propuesto diferentes metodologías. En el trabajo de #cite(label("10.1145/3832783.3834536"), form: "prose") se evalúa un marco de trabajo propuesto denominado Command Coding que requiere habilidades nivel senior en arquitectura. La metodología fue evaluada en el desarrollo de la librería all2md; el proyecto fue completado en 41 días de trabajo y se estima que acelerar el trabajo entre 25 y 40 veces el ritmo de trabajo en comparación con el desarrollo tradicional sin pérdida de la calidad. Esto se logra mediante sprints pequeños diarios que desarrollan de 3 a 5 elementos de trabajo. Los autores resaltan que saber dirigir un grupo de desarrolladores junior es equivalente a dirigir un grupo de agentes, de ahí la exigencia de este marco de trabajo.

De manera similiar, #cite(<article>, form: "prose") evaluaron una metodología enfocada en la interacción humano-IA denominada Collaborative Iterative Co-Authoring Process (CICAP). Se evaluó este marco de trabajo en el desarrollo de un plugin para la plataforma Moodle y se observó una reducción del 60% del tiempo total estimado del proyecto. El flujo de trabajo consta de 6 etapas que incluye la documentación final de los prompts y su respuesta para la reproducibilidad y aprendizajes en proyectos futuros. Esta metodología resulta particularmente interesante en el aspecto educativo, ya que puede ayudar a los estudiantes a desarrollar pensamiento crítico en la práctica.

Por otro lado, #cite(<boas2026developerneedcasestudy>, form: "prose") presentan la metodología Specification-Driven Development (SDD) como un paradigma emergente en el desarrollo asistido por IA. Esta metodología se fundamenta en el desarrollo dirigido por pruebas y el objetivo principal es generar especificaciones que un agente de IA pueda implementar sin ambigüedad. En este caso, los autores evalúan el desarrollo de una plataforma de firma digital para un banco en el que un solo desarrollador configura los roles de varios agentes (Product Manager, Specification y Developers).

=== Cambios en los roles de trabajo en proyectos asistidos por IA.

Con respecto al estudio de #cite(<boas2026developerneedcasestudy>, form: "prose"), la configuración de agentes propuesta tiene implicaciones para con la organización de un equpo de trabajo, puesto que los autores sugieren sugiere que la inteligencia artificial maximiza la tendencia de reducción de equipos de trabajo que requieren mayor coordinación, pero que disminuye la especialización que ocupa cada miembro. Mediante el uso de agentes de IA, un ingeniero puede trabajar sin sufrir la carga cognitiva de un equipo de trabajo y con los beneficios de las capacidades de un equipo de trabajo, asignando un rol a múltiples agentes de IA.

En este caso, se estructuran tres roles durante el ciclo de vida:

1. *Product manager*: agente configurado con conocimiento del dominio del problema.
2. *Agente de especificaciones*: con acceso a repositorios, microservicios, componentes, etc.
3. *Desarrolladores*: divididos entre módulos críticos, como reglas de negocio y casos de uso, y módulos no críticos como integración de APIs, configuración de cola de mensajes y código boilerplate. 

=== Generación de arquitectura de software con el uso de IA.

El diseño de arquitectura de software y sus decisiones conforman las actividades más importantes de los ingenieros de software, y con la IA generativa se han alterado estas prácticas. Con base en una encuesta, #cite(<wang2026usingllmssoftwaredesign>, form: "prose") han observado que los LLMs se han utilizado para actividades de diseño de alto nivel, descomposición modular, estructura organizacional, pros y contras, así como patrones de interacción y coordinación. 

A pesar de esto, las actividades requieren dirección por parte del desarrollador. #cite(label("10.1145/3803291.3803317"), form: "prose") indican que los ingenieros deben guiar a la IA para definir esquemas de datos y estructurar arquitecturas multicapa, de otra manera la IA genera componentes aislados que difícilmente pueden integrarse, esquemas con falta de coherencia y mecanismo de seguridad deficientes. 

Entonces, dada la importancia de guiar a la IA, #cite(<vanheesch2026remainhumansoftwarearchitecture>, form: "prose") resaltan la importancia que tiene la especificación previo a la implementación por parte de agentes de IA, puesto que la calidad de la salida es directamente proporcional a la precisión de la entrada especificada. Así lo han reportado participantes en encuestas. También señala que algunos usuarios prefieren implementar algunas características de manera independiente para que el agente aprenda de manera más rápida el estilo del código. 

Para abordar estos aspectos de la direcciónde la IA, #cite(<11575292>, form: "prose") proponen Attribute-Driven Design (ADD) como método de arquitectura, esto es descomponer el diseño arquitectónico en pasos secuenciales para generar artefactos intermedios en el proceso.

1. *Definición de rol*: configurar el perfil del LLM como arquitecto sénior que justifica cada propuesta por atributo de calidad, así como la evaluación de ventajas y desventajas.

2. *Architectural drivers*: proporcionar los drivers arquitectónicos como entradas al LLM que incluyen requisitos funcionales primarios, escenarios de atributos de calidad, restricciones y decisiones arquitectónicas. Estos artefactos deben ser prioritarios.

Si bien es necesario la generación de artefactos, también resulta importante mantenerlos actualizados conforme se avance un proyecto y con posibles cambios. Fren te a esto, #cite(<klatt2026asawagenticsoftwarearchitecture>, form: "prose") proponen Agentic-Software Architecture Workflow (A-SAW) como un flujo de trabajo de tres capas (Artifact, Agent Orchestration, Human Review) para crear artefactos de arquitectura y reducir el esfuerzo de mantenerlos actualizados en las iteraciones del ciclo de vida del software. 

=== Validación del código generado por IA

Como parte de las actividades del ciclo de vida, la validación es importante. Si las decisiones de arquitectura contemplan la revisión humana, la seguridad del código debe ser supervisada y gestionada durante el desarrollo. En la metodología de Command Coding #cite(label("10.1145/3832783.3834536")) la revisión es continua y tiene tres escenarios:

1. *Filtros automáticos de seguridad*: se ejecuta en cada commit el código, tipado, ejecución pruebas y escaneo de calidad.
2. *Revisión entre modelos*: cada 3-5 elementos de trabajo un modelo diferente del que genera el código revisa el código, vulnerabilidades, consistencia de patrones y que sea coherente con la arquitectura.
3 *Revisión humana*: la revisión de humanos se enfoca en elementos críticos de seguridad, decisiones en el diseño de APIs, alineación con la arquitectura y adecuación de pruebas.

Para el caso de las correcciones, #cite(<fawzy2026promptingverificationexperienceshapes>), señalan que los desarrolladores experimentados suelen optar por la corrección manual antes que pedirle a la IA que corrija su propio código. 

#cite(label("10.1145/3772318.3790850")) menciona además que los desarrolladores suelen solicitar explicaciones de las modificaciones de múltiples archivos, examinar diferencias de código y solicitar revisiones ante la sobre-generación de archivos o fallos. 

=== Pruebas de Software dirigidas por IA

Dentro de los controles de seguridad, las pruebas resultan en una actividad que puede ser optimizada con IA. La IA generativa también puede utilizarse para la escritura de pruebas unitarias específicas pero también para la verificación de código recién escrito para encontrar errores lógicos, vulnerabilidades o casos de refactorización #cite(label("10.1016/j.infsof.2025.107751")). 

En cuanto a las evaluaciones, #cite(label("10.1145/3702987")) propone casos de prueba técnicos basados en criterios de aceptación que utilizan lenguaje Gherkin. 

= Antecedentes de investigación y del contexto

En este apartado se presentan estudios de investigación cuyo caracter temático es similar al proyecto de investigación actual. Los siguientes estudios no forman parte de los resultados de la revisión sistemática de literatura llevada a cabo.

== Methods and Techniques of Agentic Software Engineering: A Systematic Literature Review

El artículo es una revisión sistemática de la literatura sobre los cambios que surgen a partir de la integración de agentes autónomos (por medio de modelos de lenguaje e inteligencia artificial) en el proceso de desarrollo de software. Los autores sugieren que este paradigma afecta en la toma de decisiones, la escritura de código y la colaboración en el ciclo de vida. Para esta revisión se tomaron en cuenta publicaciones de los años 2022 a 2026, siendo considerados 61 estudios de alta calidad. Los resultados apuntan que los agentes tienen potencial para automatizar el trabajo de los desarrolladores, pero que se reconocen los riesgos de coordinación, fiabilidad y explicabilidad. Es así que nace la ingeniería de software agéntica como concepto para mejorar la productividad de desarrolladores, calidad del código y automatización de procesos.

== AI-driven Software Development: A Pragmatic Path to Agentic Development Processes

El estudio presenta cuatro etapas de investigación, la primera es una revisión de la literatura sobre el desarrollo de software asistido por IA utilizando las fuentes académicas ACM Digital Library, IEEE Xplore, arXiv y Google Scholar. La segunda etapa examina las actividades de ingeniería de software con el uso de IA mediante los hallazgos de la investigación, reportes de práctica y experiencia. La tercera etapa consiste en una propuesta de modelo que distingue entre los términos asistido por IA, integración de IA y desarrollo de software dirigido por IA. La etapa final consiste en un análisis exploratorio de un caso de estudio de una compañía de software que no evalúa empíricamente el modelo propuesto pero sí lo pone en contexto. Esta etapa fue conducida con información pública disponible, plataformas, patrones de desarrollo y la experiencia de los autores.

== The AI-Native Software Development Lifecycle: A Theoretical and Practical New Methodology

El trabajo es un _white paper_ que hace una propuesta teórica de alteración del ciclo de vida de desarrollo de software que integra IA en cada etapa del desarrollo. Los autores introducen el modelo _V-Bounce_ como adaptación al modelo-V tradicional con la integración de IA de principio a fin. Se detalla que este modelo potencialmente reduce el tiempo de implementación y priorizando los requisitos, diseño de arquitectura y validación continua. También se reflexiona acerca del rol de los desarrolladores que pasan de implmentadores hacia un papel como validadores y verificadores ya que la IA se convierte en un motor de implementación. Finalmente, se concluye que es necesaria poner a prueba empíricamente el modelo, la fiabilidad y sesgo, marcos legales y éticos, la investigación hacia la ingeniería de requisitos con IA, sistemas con IA que se adapten de proyecto a proyecto y las implicaciones de seguridad.

== Assistance to Autonomy: A Systematic Literature Review of Agentic AI across the Software Development Life Cycle

La investigación se justifica dado la adopción de la IA agéntica para el desarrollo de software en las organizaciones, pero cuya adopción es carente de un marco referencial y por lo tanto es necesario hacer una síntesis madura que cubra los patrones arquitectónicos recomendados y las limitaciones existentes en los entornos de despliegue. La técnica de la investigación es la revisión sistemática de la literatura en base a cuatro fuentes de información con más de 1600 publicaciones candidatas y con una selección final de 92 estudios primarios que fueron revisados manualmente y siguiente las guías de Kitchenham. Los resultados indican que el principal factor que facilita la adopción de IA es la verificabilidad puesto que las salidas generadas por IA pueden ser evaluadas objetivamente pero las fases iniciales del ciclo de vida requieren otro enfoque. También se identifica el rol de Planificador-Ejecutor-Auditor como el principal patrón dominante.

== Agentic Artificial Intelligence in Software Engineering: Integration Points, Architectural Frameworks, Empirical Evaluation, and Governance

El artículo introduce un marco de trabajo que integra la IA agéntica en el proceso de desarrollo de software. La investigación tiene un enfoque mixto que incluye una revisión sistemática de literatura considerando los años 2024 a 2025 y un análisis cuasi-experimental basado en el cuatro proyectos de desarrollo de software empresarial en el periodo abril-septiembre de 2025. Los resultados dejan ver puntos importantes a tomar en cuenta y capacidades arquitectónicas que fueron evaluadas previo y después en estudios de referencia. El experimento en proyectos de software demostró reducir los ciclos de tiempo, mejoras en el tiempo de recuperación ante fallos y un decrecimiento en los errores de modificación. Así, se concluye que los sistemas guiados por IA agéntica son relevantes para la ingeniería de software empresarial durante el desarrollo, testeo y etapas de operación.

= Planteamiento del problema

En esta sección se ponen de manifiesto las preguntas y objetivos de la investigación. Para ambos se enuncia la pregunta y objetivos generales para luego declarar preguntas y objetivos particulares.
== Pregunta de investigación

Establecidos el planteamiento del problema se enuncia a continuación la pregunta de investigación objetivo del trabajo:

¿Cómo cambian las prácticas de la ingeniería de software en el desarrollo de proyectos cuan son impulsados por IA?

De manera consecuente, se enuncian las preguntas de investigación específicas que se abordan con el trabajo realizado:

+ ¿Cómo se estructuran las etapas del ciclo de vida de software con la integración de IA generativa?
+ Si el desarrollo se lleva a cabo con el uso de IA generativa, ¿cuáles son las metodologías de trabajo que resultan más efectivos para optimizar el desarrollo de software?
+ ¿Cuáles son las prácticas de los ingenieros de software en el diseño arquitectónico de sistemas cuando el proceso de desarrollo es dirigido por IA generativa? 
+ ¿De qué manera la integración de la IA generativa influye en la comunicación, el pensamiento crítico y la colaboración en los equipos de desarrollo de software?
+ ¿Qué prácticas de validación y aseguramiento de la calidad emplean los ingenieros de software para mitigar los riesgos del código generado por agentes de IA? 

== Objetivo General

Analizar cómo influye la inteligencia artificial en la estructuración del ciclo de vida, las metodologías de trabajo, las prácticas técnicas y competencias humanas en el desarrollo de proyectos de software.

== Objetivos Específicos

+ Analizar cómo se estructuran las etapas del ciclo de vida del software en los modelos que integran IA.
+ Determinar las metodologías de trabajo y procesos que optimizan los recursos de un proyecto de desarrollo de software mediante la orquestación de agentes de IA.
+ Identificar las prácticas actuales de diseño de arquitectura y desarrollo de sistemas de los ingenieros de software potenciadas con el uso de IA.
+ Examinar la comunicación, pensamiento crítico y trabajo colaborativo de los ingenieros de software en un contexto de trabajo asistido por IA.
+ Identificar las prácticas de validación y aseguramiento de la calidad que emplean los ingenieros de software para mitigar los riesgos del código generado por agentes de IA. 

= Justificación del problema 

La industria de desarrollo de software actual demanda tiempos de entrega cada vez más rápidos y cortos plazos de tiempo, lo cual implica presión que generan ciertos conflictos que afectan el proyecto. #cite(<7961895>, form: "prose") indican que los problemas asociados con la presión en tiempos de entrega incluyen una mayor probabilidad de cometer errores, mayor número de defectos, trabajo posterior al despliegue, falta de coordinación en los equipos de trabajo, etc.

En el panorama actual, la construcción de software utilizando IA generativa ha significado una contribución importante para acelerar los proyectos y mejorar los tiempos de entrega. Evalua­ciones realizadas por #cite(<11438791>, form: "prose"), tras analizar 50 proyectos de software, se encontró que un framework impulsado por IA generativa logró la reducción de 50.6% en el tiempo de desarrollo en todo el ciclo de vida del software.

La investigación actual tiene como propósito determinar las tendencias actuales de cons­trucción de software y se justifica debido a implicaciones relevantes para con las exigencias de la industria del desarrollo. Debido al cambio de paradigma de la forma de hacer ingeniería de software las funciones de los ingenieros se han replanteado y es pertinente identificar formalmente cuáles son estas nuevas prácticas, metodologías, y enfoques actuales.

Esta investigación se considera viable ya que se fundamenta en la revisión documental de literatura científica publicada entre 2020 y 2026 procedente de las bases de datos IEEE, ACM Digital Library, Science Direct, Scopus y Arxiv. 

= Diseño de la investigación

Para establecer la estrategia del trabajo, se toman en cuenta las contribuciones a la metodología de investigación de #cite(<sampieri2014metodología>, form: "prose").

El estudio tiene un enfoque descriptivo cuyo objeto de estudio son las tendencias actuales de desarrollo de software y su adaptación para el aprendizaje. Por tal motivo, es una investigación cualitativa y no experimental ya que se fundamenta en la revisión de literatura científica para la comprensión de las prácticas de construcción de software modernas. Debido al enfoque descriptivo, no hay manipulación de variables que deban estudiarse por un periodo longitudinal. En tal caso, se trata de una investigación de temporalidad transversal con respecto a la recopilación de información científica.

= Técnica e instrumentos de investigación

La técnica seleccionada fue la Revisión Sistemática de la Literatura (RSL), desarrollada bajo las directrices metodológicas de Kitchenham y Charters. Esta técnica se eligió porque ofrece un procedimiento explícito, replicable y auditable para identificar, filtrar y sintetizar la evidencia científica disponible sobre un tema. Dado que la integración de la IA en la ingeniería de software es un campo reciente y con una producción de literatura acelerada, la RSL permite delimitar qué se ha estudiado, con qué rigor y con qué resultados, sin depender de la selección arbitraria de fuentes. 

El proceso inició con la formulación de cinco preguntas de investigación, a partir de las cuales se definieron cinco cadenas de búsqueda en los siguientes ámbitos de desarrollo con IA: etapas del ciclo de vida, metodologías de trabajo con inteligencia artificial, diseño arquitectónico, dinámicas de colaboración, comunicación y pensamiento crítico y validación de la calidad del código generado con IA. Cada cadena combinó términos relativos a la ingeniería de software, a la IA generativa y al aspecto específico de interés. Se adaptó la sintaxis de búsqueda a cada base de datos y se limitó el periodo de publicación a 2020-2026.

Los resultados se depuraron en tres etapas. En la primera se aplicaron criterios formales (periodo de publicación, idioma y acceso completo al documento). En la segunda se revisaron el título y el resumen y se descartaron los estudios ajenos al área de ingeniería o computación, así como las presentaciones y los reportes técnicos. En la tercera se leyó el contenido completo y se eliminaron duplicados para únicamente los estudios que respondían al menos una pregunta de investigación. De los 58,055 registros recuperados, 13,097 superaron la primera etapa, 501 la segunda y 30 la tercera.

Los instrumentos empleados fueron las cadenas de búsqueda, la tabla de criterios de inclusión y exclusión, y el cuestionario de calidad propuesto por Kitchenham, compuesto por 12 preguntas con respuesta afirmativa (1 punto), parcial (0.5) o negativa (0). Se puso especial énfasis en las preguntas 3, 4 y 5, relativas a la recopilación de datos. Las fuentes con una puntuación menor a 2 se identificaron como estudios secundarios o propuestas teóricas sin datos empíricos.

Para el análisis de los datos se elaboraron tablas de síntesis por pregunta de investigación y figuras descriptivas sobre la distribución de los estudios por año, el tipo de investigación y la proporción de estudios que proponen marcos de trabajo. Estas permitieron contrastar los hallazgos de cada fuente y derivar las conclusiones.

= Unidades de análisis: población y muestra

La investigación se basa en la revisión documental de publicaciones científicas. La población se conformó por la literatura indexada en cinco bases de datos: IEEE Xplore, ACM Digital Library, Scopus, ScienceDirect y arXiv. IEEE y ACM concentran gran parte de la producción especializada en ingeniería de software y ciencias de la computación. Scopus y ScienceDirect aportan cobertura multidisciplinaria y revistas arbitradas, mientras que arXiv permite acceder a versiones preliminares de artículos. Esto es relevante porque los marcos de trabajo con IA son nuevos que parte de la evidencia aún no se encuentran en estado de publicación.

La muestra se obtuvo mediante un muestreo por criterio, ya que los estudios se seleccionaron según su relación para las preguntas de investigación. Tras aplicar los criterios de inclusión y exclusión en tres etapas y la evaluación de calidad, la selección final fue de 20 estudios. Por base de datos, arXiv aportó 6, ACM 6, Scopus 4, IEEE 3 y ScienceDirect 1.

#[
  #set page(flipped: true)
  = Cronograma de la investigación

  En la @gantt se muestra el cronograma de actividades que se llevo a cabo para el desarrollo del trabajo de investigación. Abarca desde el periodo del 1 de septiembre de 2026 hasta la entrega final que es el 4 de diciembre de 2026.

  #align(center + horizon)[
    #figure(
      image("../images/gantt.png", width: 110%),
      caption: [Diagrama de Gantt.]
    ) <gantt>
  ]
]

// Referencias
#pagebreak()

#bibliography("../references.bib", style: "apa")

#set heading(numbering: none)

= Anexos
# Modelo Operativo, Taxonomía y Ways of Working

## 1. Principio Rector del Product Coaching
El rol del **Product Coach** no es actuar como un "Super PM", un gerente de proyectos ni un reemplazo del liderazgo del equipo. Su propósito es **elevar la madurez del sistema de producto**: instalar capacidades, visibilizar cuellos de botella, asegurar el rigor en la evidencia y alinear la estrategia con la ejecución, garantizando que **la propiedad y la decisión del producto permanezcan siempre en el Product Manager**.

---

## 2. Taxonomía y Fronteras de Roles (Coach vs. PM vs. Tech Lead)

Para evitar solapamientos y fricciones en los squads, se establece una división clara de responsabilidades:

| Dimensión | Product Manager (PM) | Product Coach | Tech Lead / Engineering |
| :--- | :--- | :--- | :--- |
| **Visión y Estrategia** | Define el *Qué* y el *Por qué* del producto/squad. | Desafía la estrategia con preguntas críticas y asegura alineación con OKRs de compañía. | Aporta viabilidad técnica, arquitectura y escalabilidad. |
| **Discovery & Evidencia** | Lidera la investigación, prioriza hipótesis y decide qué construir. | Diseña junto al PM el framework de discovery, facilita síntesis y valida rigor metodológico. | Participa en discovery temprano para evaluar riesgos técnicos y prototipar. |
| **Priorización & Roadmap** | Toma la decisión final sobre el backlog y los compromisos del quarter. | Provee modelos de priorización basados en valor/impacto y facilita trade-offs con stakeholders. | Estima esfuerzo, identifica dependencias técnicas y deuda técnica. |
| **Métricas y Outcomes** | Es dueño de los KPIs de negocio y adopción del producto. | Diseña el sistema de *Value Delivery Metrics* y entrena al squad en análisis de datos. | Instrumenta analítica, telemetría y asegura calidad/estabilidad. |
| **Madurez y Hábitos** | Ejecuta las prácticas dentro de su squad. | Diagnostica madurez, rediseña procesos y mentorea 1:1 al PM en habilidades blandas y técnicas. | Promueve buenas prácticas de ingeniería y entrega continua (CI/CD). |

---

## 3. Matriz RACI de Decisiones Críticas

* **R** = Responsable (Ejecuta) | **A** = Accountable (Decide / Rinde cuentas) | **C** = Consultado | **I** = Informado

| Actividad / Decisión | Product Manager | Product Coach | Tech Lead / Design | Stakeholders / Líderes |
| :--- | :---: | :---: | :---: | :---: |
| **Priorización del Backlog del Squad** | **A / R** | **C** | **C** | **I** |
| **Construcción de Business Case para nueva iniciativa** | **A / R** | **C** *(Co-diseña)* | **C** | **I** |
| **Diseño del Framework de Discovery y Experimentación** | **R** | **A / R** | **C** | **I** |
| **Definición de OKRs Trimestrales del Squad** | **A / R** | **C** | **C** | **C** |
| **Rediseño de procesos cross-squad (Ways of Working)** | **C** | **A / R** | **C** | **I** |
| **Decisión de Pivotar o Matar una funcionalidad** | **A / R** | **C** | **C** | **I** |
| **Sesiones de Mentoring y Desarrollo de Capacidades PM** | **R** | **A / R** | **I** | **I** |

---

## 4. Rediseño del Flujo Operativo (De *Feature Factory* a *Outcome-Driven*)

### Diagnóstico Inicial (Estado Actual)
* Los squads reciben soluciones predefinidas ("necesitamos un botón X") directamente de áreas comerciales o directivas.
* El 85% del tiempo se invierte en *Delivery* y menos del 15% en *Discovery*.
* Se mide el éxito por velocidad de entrega (*Story Points* / fechas cumplidas) y no por impacto en el usuario o el negocio.

### Nuevo Flujo End-to-End (Dual-Track Continuo)

1. **Ingesta de Oportunidades (No de Features):** Todo requerimiento de stakeholders ingresa como un *Opportunity Statement* vinculado a un objetivo de negocio o dolor de usuario, no como una especificación cerrada.
2. **Triaje y Alineamiento de Portafolio (Quincenal):** El PM, con facilitación del Product Coach, evalúa el encaje estratégico con los OKRs vigentes antes de asignar tiempo de discovery.
3. **Track de Discovery (Continuo):** El trío de producto (PM, Product Designer, Tech Lead) formula hipótesis, realiza entrevistas/pruebas de concepto y valida deseabilidad, viabilidad y factibilidad.
4. **Gate de Evidencia (Go / No-Go):** Antes de pasar a desarrollo formal, toda iniciativa de impacto medio/alto requiere un *1-Pager / Business Case ligero* con hipótesis validada y métrica de éxito definida.
5. **Track de Delivery & Medición Post-Lanzamiento:** Tras el despliegue, el squad revisa a los 15 y 30 días el impacto real en las métricas de producto (BigQuery / Analytics) para decidir si iterar, escalar o retirar.

---

## 5. Cadencia de Acompañamiento del Product Coach (Primeros 90 Días)

| Horizonte | Foco Principal | Rituales y Entregables del Coach |
| :--- | :--- | :--- |
| **Días 1–30: Diagnóstico y Confianza** | Observar sin interrumpir; entender dinámicas reales y construir rapport con PMs y líderes. | • Shadowing en ceremonias clave.<br>• Entrevistas 1:1 con PMs, Tech Leads y stakeholders.<br>• Línea base de madurez del squad y mapeo de cuellos de botella en Jira. |
| **Días 31–60: Co-creación y Pilotos** | Instalar hábitos de discovery y métricas de valor en casos reales del backlog actual. | • Facilitación de talleres de *Opportunity Solution Trees* y *Business Cases*.<br>• Implementación de tablero de *Value Delivery Metrics*.<br>• Mentoring semanal 1:1 con cada PM. |
| **Días 61–90: Autonomía y Escalamiento** | Consolidar prácticas, reducir dependencia del Coach y estandarizar aprendizajes entre squads. | • Comunidad de Práctica (CoP) de Producto.<br>• Revisión trimestral de portafolio (QBR) basada en outcomes.<br>• Re-evaluación de madurez y plan de evolución continua. |

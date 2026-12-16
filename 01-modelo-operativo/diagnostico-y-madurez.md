# Diagnóstico y Matriz de Madurez de Producto por Squad

**Autor:** Nelson Aguayo (Product Coach)  
**Objetivo:** Establecer una línea base objetiva sobre las prácticas de producto de cada squad para personalizar el plan de coaching y medir su evolución trimestral hacia la autonomía.

---

## 1. Modelo de Madurez de Producto (4 Niveles)

El Product Coach evalúa a cada squad en 5 dimensiones clave utilizando una escala de 4 niveles de madurez:

| Dimensión | Nivel 1: Feature Factory (Reactivo) | Nivel 2: En Transición (Estructurado) | Nivel 3: Outcome-Driven (Empoderado) | Nivel 4: Alto Desempeño (Autónomo) |
| :--- | :--- | :--- | :--- | :--- |
| **Estrategia y OKRs** | El squad ejecuta una lista cerrada de features pedidas por negocio o gerencia. | Existen OKRs trimestrales, pero aún se traducen como una lista de entregables. | El squad tiene objetivos medibles de negocio/usuario y decide qué construir para moverlos. | Alineación total de portafolio; el squad ajusta su estrategia dinámicamente según aprendizajes. |
| **Discovery y Evidencia** | No hay validación previa; se pasa directo de la idea al desarrollo. | Se hacen entrevistas esporádicas, pero sin rigor ni conexión con el backlog. | *Continuous Discovery* semanal (PM + Design + Tech) antes de comprometer desarrollo. | Cultura científica consolidada; se invalidan hipótesis rápido y se celebra el aprendizaje. |
| **Toma de Decisiones** | Basada en opiniones (*HiPPO*) o urgencia del stakeholder que más presiona. | Se usan matrices básicas de priorización, pero ceden fácil ante presión externa. | Decisiones respaldadas por datos (BigQuery) y evidencia cualitativa validada. | El PM lidera con autonomía total y transparencia; stakeholders confían en el proceso. |
| **Flujo y Entrega (Delivery)** | Sprints sobrecargados, deuda técnica alta y despliegues lentos o riesgosos. | Ceremonias ágiles instaladas, pero con cuellos de botella en QA o dependencias. | Flujo continuo predecible (*Cycle Time* estable) e iteraciones pequeñas de bajo riesgo. | Entrega continua de alto impacto; equipo multidisciplinario con responsabilidad compartida. |
| **Medición de Valor** | Solo se mide velocidad (*Story Points*) y cumplimiento de fechas de lanzamiento. | Se revisan métricas de uso básicas ocasionalmente tras lanzar. | Tablero activo de *Value Delivery Metrics* revisado cada 15 días para decidir iteraciones. | Experimentación A/B nativa y conexión directa entre métricas de producto e impacto financiero. |

---

## 2. Diagnóstico Línea Base — Caso NexaPay B2B

Al aplicar la evaluación inicial a los 4 squads de **NexaPay B2B**, se detecta el siguiente estado actual:

| Squad | Estrategia y OKRs | Discovery | Decisiones | Flujo / Delivery | Medición de Valor | Nivel Promedio | Foco Prioritario de Coaching (Q1) |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :--- |
| **Squad Onboarding** | Nivel 2 | Nivel 1 | Nivel 2 | Nivel 2 | Nivel 1 | **1.6** | Instalar *Continuous Discovery*, armar Business Case KYC y tablero de conversión. |
| **Squad Pagos Core** | Nivel 2 | Nivel 2 | Nivel 2 | Nivel 3 | Nivel 2 | **2.2** | Elevar rigor en experimentos antes de tocar flujos críticos y conectar a OKRs. |
| **Squad Conciliación** | Nivel 1 | Nivel 1 | Nivel 1 | Nivel 2 | Nivel 1 | **1.2** | Rediseñar ingesta de requerimientos (frenar pedidos directos de ventas) y RACI. |
| **Squad Analytics** | Nivel 2 | Nivel 2 | Nivel 3 | Nivel 2 | Nivel 2 | **2.2** | Habilitar analítica *self-service* (BigQuery) para democratizar datos al resto. |

---

## 3. Protocolo de Evaluación Continua
1. **Autoevaluación del Squad (Taller de 60 min):** El trío de producto (PM, Product Designer, Tech Lead) califica su percepción en cada dimensión para fomentar reflexión interna.
2. **Calibración con Evidencia (Product Coach):** El Coach contrasta la autoevaluación con datos reales (historial de Jira, porcentaje de iniciativas con discovery previo, uso de dashboards).
3. **Plan de Acción Trimestral:** Se eligen máximo **2 dimensiones** a mejorar por quarter para evitar saturación operativa y asegurar adopción real de hábitos.

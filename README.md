# Product Coaching & Enablement Framework — Caso Práctico

**Candidato:** Nelson Aguayo  
**Rol:** Product Coach  

---

## 1. Contexto y Propósito
Este repositorio presenta un modelo integral de acompañamiento, rediseño de procesos y habilitación de capacidades para squads de producto digital. El enfoque parte de un principio fundamental: **el Product Coach desarrolla capacidades, visibiliza el flujo de valor y eleva la calidad de la evidencia, mientras que la decisión de producto pertenece siempre al Product Manager.**

> *Nota metodológica:* Dado que el enfoque puede aplicarse a distintos contextos de negocio, este entregable utiliza como caso base **NexaPay B2B** (plataforma financiera SaaS con 4 squads en transición desde un modelo orientado a outputs hacia uno orientado a outcomes).

---

## 2. Arquitectura de la Solución

| Módulo | Objetivo Estratégico | Entregables Clave |
| :--- | :--- | :--- |
| **01. Modelo Operativo** | Estandarizar taxonomía, roles y rituales sin burocratizar. | Matriz de madurez de squads, acuerdo de roles (Coach vs. PM) y cadencia de ceremonias. |
| **02. Discovery & Experimentación** | Reducir el riesgo de construir features sin impacto antes de pasar a desarrollo. | Flujo de *Continuous Discovery*, fichas de hipótesis y matriz de priorización. |
| **03. Business Case & Portafolio** | Conectar iniciativas con OKRs y medir impacto real en el negocio. | *Business Case* de rediseño de Onboarding B2B y tablero de *Value Delivery Metrics*. |
| **04. Aceleración con IA** | Integrar IA generativa y analítica de datos en el flujo diario del squad. | Playbook de prompts (Claude/Gemini) para PRDs/síntesis y queries SQL para BigQuery. |

---

## 3. Resumen Ejecutivo por Pilar

### A. Modelo Operativo y Ways of Working
* **Diagnóstico:** Identificación de cuellos de botella entre negocio, diseño e ingeniería.
* **Gobernanza:** Definición clara de fronteras para evitar que el Coach actúe como un "Super PM" o un *Scrum Master* operativo.

### B. Toma de Decisiones Basada en Evidencia
* **Hipótesis antes que Roadmap:** Todo requerimiento entra como oportunidad a validar mediante entrevistas, prototipos o pruebas de concepto antes de comprometer capacidad de ingeniería.
* **Métricas de Valor (Value Delivery):** Seguimiento conjunto de métricas de flujo (*Lead Time*, *Cycle Time* en Jira) y métricas de impacto (*Time-to-Value*, activación y retención en BigQuery).

### C. Business Case (Caso Aplicado: Onboarding Automatizado B2B)
* **Problema:** El alta manual de clientes corporativos toma 12 días y genera un 32% de abandono.
* **Propuesta:** Automatización del flujo KYC y configuración inicial mediante validación progresiva.
* **Impacto Esperado:** Reducción del *Time-to-Value* en un 50% (de 12 a 6 días) y aumento de conversión en 15 puntos porcentuales en Q1.

### D. Adopción Estratégica de IA (AI-First Product Ops)
* **Discovery & Documentación:** Flujos estructurados para sintetizar entrevistas de usuarios, detectar patrones de dolor y generar borradores de PRDs en minutos.
* **Data Self-Service:** Plantillas SQL en BigQuery asistidas por IA para que los PMs consulten cohortes de retención sin depender exclusivamente del equipo de datos.

---

## 4. Cómo navegar este repositorio
1. Revisa `01-modelo-operativo/` para ver el plan de acompañamiento de los primeros 90 días con un squad.
2. Explora `03-business-case-y-metricas/` para analizar el caso financiero y la estructura de OKRs.
3. Consulta `04-aceleracion-con-ia/` para ver las herramientas prácticas aplicables desde el día uno por los PMs.

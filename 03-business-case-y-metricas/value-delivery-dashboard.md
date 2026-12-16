# Sistema de Value Delivery Metrics (Flujo Jira + Impacto BigQuery)

**Autor:** Nelson Aguayo (Product Coach)  
**Propósito:** Visibilizar el flujo real de entrega de valor de punta a punta, conectando la eficiencia operativa del equipo (Jira) con los resultados de negocio y comportamiento del cliente (BigQuery).

---

## 1. Arquitectura de Medición en 3 Capas

Para evitar métricas vanidosas, el sistema organiza los indicadores en tres niveles conectados:

1. **Capa 1 — Salud del Discovery (Aprendizaje):** ¿Estamos validando antes de construir?
2. **Capa 2 — Eficiencia del Flujo / Delivery (Jira):** ¿Qué tan rápido y predecible transformamos una idea validada en software en producción?
3. **Capa 3 — Impacto y Outcomes (BigQuery):** ¿El software entregado realmente cambió el comportamiento del usuario y generó valor de negocio?

---

## 2. Diccionario de Métricas del Tablero

| Capa | Métrica | Definición / Fórmula | Fuente de Datos | Meta Squad | Señal de Alerta (Trigger de Coaching) |
| :--- | :--- | :--- | :--- | :---: | :--- |
| **Discovery** | **Ratio de Iniciativas Validadas** | % de épicas que pasan a desarrollo con hipótesis documentada y evidencia previa. | Confluence / Jira | **≥ 85%** | Si cae bajo 60%, el squad volvió a operar como *feature factory*. |
| **Discovery** | **Tasa de Invalidación Temprana** | % de ideas descartadas en fase de prototipo/experimento sin gastar código. | Registro Discovery | **20% – 35%** | Si es 0%, no se están probando supuestos realmente riesgosos. |
| **Flujo (Jira)** | **Lead Time for Changes** | Tiempo desde que una historia aprobada entra a *Ready* hasta que llega a producción. | Jira + GitHub | **≤ 7 días** | Si supera 12 días, revisar tamaño de historias (slicing) y bloqueos QA. |
| **Flujo (Jira)** | **Cycle Time** | Tiempo activo desde que un desarrollador inicia trabajo (*In Progress*) hasta *Done*. | Jira | **≤ 3.5 días** | Indica exceso de trabajo en progreso (WIP) o deuda técnica. |
| **Flujo (Jira)** | **Flow Efficiency** | $\frac{\text{Tiempo Activo de Trabajo}}{\text{Tiempo Total (Activo + Espera)}} \times 100$ | Jira (Estados) | **≥ 40%** | Si es <25%, hay cuellos de botella graves en aprobaciones o dependencias. |
| **Outcome** | **Time-to-Value (TTV)** | Mediana de días entre el registro de la empresa y su primera transacción exitosa. | BigQuery | **≤ 5 días** | Fricción en onboarding o caída de rendimiento en validación KYC. |
| **Outcome** | **Feature Adoption Rate (30d)** | % de cuentas activas que usan una nueva funcionalidad al menos 2 veces en sus primeros 30 días. | BigQuery | **≥ 35%** | Problema de descubribilidad UX o solución sin ajuste real al problema. |

---

## 3. Cadencia de Revisión y Toma de Decisiones

* **Semanal (Squad Sync — 20 min):** Revisión del embudo en BigQuery (*TTV*, conversión KYC, errores) para detectar anomalías inmediatas y ajustar experimentos en curso.
* **Quincenal (Sprint Review & Retro — 30 min):** Análisis de métricas de flujo en Jira (*Cycle Time* y *Flow Efficiency*) facilitado por el Product Coach para eliminar impedimentos sistémicos.
* **Mensual (Product Portfolio Review — 45 min):** Presentación ejecutiva a líderes y stakeholders mostrando la evolución de los *Outcomes* frente a los OKRs trimestrales, decisiones de escalar o retirar features lanzadas hace 30 días, y prioridades del siguiente mes.

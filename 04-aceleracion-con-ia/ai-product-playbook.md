# AI-First Product Operations: Playbook de Aceleración con IA

**Autor:** Nelson Aguayo (Product Coach)  
**Enfoque:** Adopción responsable, gobernada y de alto impacto de IA Generativa y Analítica en Squads de Producto.

---

## 1. Principio de Adopción: "IA como Copiloto, no como Piloto Automático"
El objetivo de integrar Inteligencia Artificial en los squads no es generar documentos extensos más rápido, sino **comprimir el ciclo de aprendizaje (Discovery → Validación → Decisión)** y liberar tiempo cognitivo del Product Manager para hablar con clientes y pensar estratégicamente.

### Reglas de Gobernanza y Uso Responsable
1. **Human-in-the-Loop (HITL) Obligatorio:** Ningún PRD, hipótesis o consulta SQL generada por IA pasa a producción o a stakeholders sin validación crítica del PM o Tech Lead.
2. **Privacidad y Sanitización (PII):** Prohibido ingresar datos personales identificables de clientes (RUT, nombres, cuentas bancarias, tokens) en modelos públicos. Todo transcript de entrevista debe anonimizarse antes del procesamiento.
3. **Trazabilidad de Evidencia:** Al sintetizar investigación con IA, se exige citar textualmente la fuente o entrevista de origen para evitar alucinaciones o sesgos de confirmación.

---

## 2. Casos de Uso Aplicados al Ciclo de Vida del Producto

| Etapa del Flujo | Dolor Tradicional del PM | Solución con IA (Claude / Gemini / Claude Code) | Impacto Esperado |
| :--- | :--- | :--- | :--- |
| **1. Síntesis de Discovery** | 6–8 horas transcribiendo y etiquetando entrevistas de usuarios manualmente. | Clustering automático de dolores, extracción de citas literales y mapeo en *Opportunity Solution Trees*. | **-70% tiempo de síntesis** |
| **2. Definición & PRDs** | Documentos inconsistentes, falta de criterios de aceptación y casos borde olvidados. | Co-redacción de *1-Pagers* y PRDs estructurados con detección automática de *edge cases* y riesgos. | **+50% claridad en handoff** |
| **3. Prototipado Rápido** | Esperar semanas por disponibilidad de diseño/frontend para validar una idea. | Creación de prototipos interactivos funcionales (HTML/React) mediante **Claude Code / Codex** para testear con usuarios en horas. | **Validación en < 48 hrs** |
| **4. Analítica Self-Service** | Dependencia de Data Analysts para consultas básicas en **BigQuery**. | Generación y explicación de queries SQL en BigQuery sobre esquemas conocidos para medir cohortes y funnels. | **Autonomía analítica del PM** |

---

## 3. Biblioteca de Prompts Estandarizados para el Squad

### A. Síntesis de Entrevistas de Usuarios (Sin Sesgos)
> **Cuándo usar:** Después de realizar 5+ entrevistas de descubrimiento.
>
> **Prompt:**
> ```text
> Actúa como un Senior Product Researcher. Analiza las siguientes transcripciones anonimizadas de entrevistas sobre [TEMA, ej. Onboarding B2B].
> 1. Identifica los 5 dolores principales ordenados por frecuencia e intensidad emocional.
> 2. Para cada dolor, incluye 2 citas textuales exactas indicando el ID de la entrevista (ej. [Entrevista #3]).
> 3. Señala contradicciones entre lo que los usuarios dicen que hacen y lo que realmente hacen.
> 4. Lista 3 supuestos riesgosos que aún no tienen suficiente evidencia y requieren validación adicional.
> No inventes información que no esté en el texto.
> ```

### B. Red-Teaming de Business Case y PRD (Abogado del Diablo)
> **Cuándo usar:** Antes de presentar una iniciativa al Comité de Portafolio o iniciar desarrollo.
>
> **Prompt:**
> ```text
> Actúa como un VP de Producto y un Arquitecto de Riesgo escépticos. Revisa el siguiente borrador de Business Case / PRD: [PEGAR TEXTO].
> 1. Identifica los 4 puntos ciegos más peligrosos (técnicos, operativos, legales o de adopción).
> 2. Cuestiona los supuestos financieros o de conversión que parezcan excesivamente optimistas.
> 3. Sugiere un experimento mínimo viable (MVP / Fake Door / Concierge) que permita validar la hipótesis principal en menos de 1 semana sin escribir código de producción.
> ```

### C. Generador de Consultas SQL para BigQuery (Value Delivery Metrics)
> **Cuándo usar:** Para medir el *Time-to-Value* y conversión del embudo de onboarding sin esperar turno en el equipo de BI.
>
> **Prompt:**
> ```text
> Actúa como un Analytics Engineer experto en Google BigQuery (Standard SQL).
> Tengo la tabla `nexapay_prod.user_events` con las columnas: `company_id` (STRING), `event_name` (STRING), `event_timestamp` (TIMESTAMP), `kyc_status` (STRING).
> Escribe una consulta SQL optimizada y comentada paso a paso que calcule, por cohorte mensual de registro (`company_registered`):
> 1. Total de empresas registradas.
> 2. Porcentaje que completa `kyc_approved`.
> 3. Porcentaje que realiza su `first_transaction_completed`.
> 4. Mediana (PERCENTILE_CONT 0.5) de días transcurridos entre `company_registered` y `first_transaction_completed` (Time-to-Value).
> ```

---

## 4. Ejemplo de Entregable Técnico: Query SQL Lista para BigQuery

Como parte del habilitamiento técnico al squad, se deja a disposición de los PMs la plantilla base para monitorear el *Business Case* de Onboarding directamente en BigQuery:

```sql
-- Cálculo de Conversión de Onboarding y Time-to-Value (Mediana en días) por Cohorte
WITH base_events AS (
  SELECT
    company_id,
    MIN(CASE WHEN event_name = 'company_registered' THEN event_timestamp END) AS registered_at,
    MIN(CASE WHEN event_name = 'kyc_approved' THEN event_timestamp END) AS kyc_approved_at,
    MIN(CASE WHEN event_name = 'first_transaction_completed' THEN event_timestamp END) AS first_tx_at
  FROM `nexapay_prod.user_events`
  WHERE event_timestamp >= TIMESTAMP_SUB(CURRENT_TIMESTAMP(), INTERVAL 180 DAY)
  GROUP BY company_id
),
cohort_metrics AS (
  SELECT
    FORMAT_TIMESTAMP('%Y-%m', registered_at) AS cohort_month,
    company_id,
    CASE WHEN kyc_approved_at IS NOT NULL THEN 1 ELSE 0 END AS is_kyc_approved,
    CASE WHEN first_tx_at IS NOT NULL THEN 1 ELSE 0 END AS is_activated,
    TIMESTAMP_DIFF(first_tx_at, registered_at, HOUR) / 24.0 AS days_to_value
  FROM base_events
  WHERE registered_at IS NOT NULL
)
SELECT
  cohort_month,
  COUNT(company_id) AS total_registered,
  ROUND(AVG(is_kyc_approved) * 100, 1) AS pct_kyc_approved,
  ROUND(AVG(is_activated) * 100, 1) AS pct_activated,
  ROUND(APPROX_QUANTILES(days_to_value, 100)[OFFSET(50)], 1) AS median_time_to_value_days
FROM cohort_metrics
GROUP BY cohort_month
ORDER BY cohort_month DESC;

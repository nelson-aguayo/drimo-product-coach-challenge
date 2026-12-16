-- ============================================================================
-- PLANTILLAS SQL PARA GOOGLE BIGQUERY — VALUE DELIVERY & PRODUCT ANALYTICS
-- Autor: Nelson Aguayo (Product Coach)
-- Propósito: Habilitar a los Product Managers para consultar métricas de 
-- activación, retención y adopción de features de forma autónoma (Self-Service).
-- ============================================================================


-- ----------------------------------------------------------------------------
-- 1. FUNNEL DE ONBOARDING Y TIME-TO-VALUE (TTV) POR COHORTE MENSUAL
-- Mide la conversión de punta a punta y la mediana de días hasta la 1ra tx.
-- ----------------------------------------------------------------------------
WITH base_events AS (
  SELECT
    company_id,
    MIN(CASE WHEN event_name = 'company_registered' THEN event_timestamp END) AS registered_at,
    MIN(CASE WHEN event_name = 'sandbox_accessed' THEN event_timestamp END) AS sandbox_at,
    MIN(CASE WHEN event_name = 'kyc_submitted' THEN event_timestamp END) AS kyc_submitted_at,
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
    CASE WHEN sandbox_at IS NOT NULL THEN 1 ELSE 0 END AS used_sandbox,
    CASE WHEN kyc_submitted_at IS NOT NULL THEN 1 ELSE 0 END AS submitted_kyc,
    CASE WHEN kyc_approved_at IS NOT NULL THEN 1 ELSE 0 END AS approved_kyc,
    CASE WHEN first_tx_at IS NOT NULL THEN 1 ELSE 0 END AS activated_customer,
    TIMESTAMP_DIFF(first_tx_at, registered_at, HOUR) / 24.0 AS days_to_value
  FROM base_events
  WHERE registered_at IS NOT NULL
)
SELECT
  cohort_month,
  COUNT(company_id) AS total_registered,
  ROUND(AVG(used_sandbox) * 100, 1) AS pct_sandbox,
  ROUND(AVG(submitted_kyc) * 100, 1) AS pct_kyc_submitted,
  ROUND(AVG(approved_kyc) * 100, 1) AS pct_kyc_approved,
  ROUND(AVG(activated_customer) * 100, 1) AS pct_activated_outcome,
  ROUND(APPROX_QUANTILES(days_to_value, 100)[OFFSET(50)], 1) AS median_ttv_days
FROM cohort_metrics
GROUP BY cohort_month
ORDER BY cohort_month DESC;


-- ----------------------------------------------------------------------------
-- 2. IMPACTO DEL EXPERIMENTO A/B (SANDBOX INMEDIATO VS. FLUJO TRADICIONAL)
-- Compara tasa de conversión y velocidad entre el grupo control y tratamiento.
-- ----------------------------------------------------------------------------
WITH experiment_users AS (
  SELECT
    company_id,
    experiment_variant, -- 'control' vs 'treatment_progressive_kyc'
    MIN(CASE WHEN event_name = 'company_registered' THEN event_timestamp END) AS reg_time,
    MIN(CASE WHEN event_name = 'kyc_approved' THEN event_timestamp END) AS kyc_time
  FROM `nexapay_prod.experiment_events`
  WHERE experiment_id = 'EXP_2027_Q1_PROGRESSIVE_ONBOARDING'
  GROUP BY company_id, experiment_variant
)
SELECT
  experiment_variant,
  COUNT(DISTINCT company_id) AS sample_size,
  COUNTIF(kyc_time IS NOT NULL) AS total_kyc_approved,
  ROUND(SAFE_DIVIDE(COUNTIF(kyc_time IS NOT NULL), COUNT(DISTINCT company_id)) * 100, 2) AS conversion_rate_pct,
  ROUND(AVG(TIMESTAMP_DIFF(kyc_time, reg_time, HOUR)), 1) AS avg_hours_to_kyc_approval
FROM experiment_users
WHERE reg_time IS NOT NULL
GROUP BY experiment_variant;


-- ----------------------------------------------------------------------------
-- 3. ADOPCIÓN DE NUEVA FUNCIONALIDAD (FEATURE ADOPTION RATE A 30 DÍAS)
-- Evalúa qué porcentaje de clientes activos adopta recurrentemente una feature.
-- ----------------------------------------------------------------------------
WITH active_companies AS (
  SELECT DISTINCT company_id
  FROM `nexapay_prod.user_events`
  WHERE event_name = 'transaction_completed'
    AND event_timestamp >= TIMESTAMP_SUB(CURRENT_TIMESTAMP(), INTERVAL 30 DAY)
),
feature_usage AS (
  SELECT
    company_id,
    COUNT(*) AS usage_count
  FROM `nexapay_prod.user_events`
  WHERE event_name = 'bulk_payment_uploaded' -- Reemplazar por el evento de la feature a medir
    AND event_timestamp >= TIMESTAMP_SUB(CURRENT_TIMESTAMP(), INTERVAL 30 DAY)
  GROUP BY company_id
)
SELECT
  COUNT(a.company_id) AS total_active_companies_30d,
  COUNTIF(f.usage_count >= 1) AS tried_at_least_once,
  COUNTIF(f.usage_count >= 2) AS adopted_recurring_2plus,
  ROUND(SAFE_DIVIDE(COUNTIF(f.usage_count >= 2), COUNT(a.company_id)) * 100, 1) AS recurring_adoption_rate_pct
FROM active_companies a
LEFT JOIN feature_usage f
  ON a.company_id = f.company_id;

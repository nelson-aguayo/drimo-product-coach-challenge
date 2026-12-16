# Business Case & Value Delivery: Automatización del Onboarding B2B

**Iniciativa:** Fast-Track Onboarding & Validación KYC (Know Your Customer) Progresiva  
**Squad:** Onboarding & Activación  
**Sponsor / PM:** Product Manager del Squad (Co-diseñado con facilitación de Product Coach)  
**Horizonte:** Q1 2027  

---

## 1. Resumen Ejecutivo y Alineamiento Estratégico (OKRs)

Actualmente, el proceso de alta (onboarding) de clientes corporativos en **NexaPay B2B** es semi-manual y secuencial. Esto genera un cuello de botella operativo que frena el crecimiento de ingresos recurrentes (MRR) y consume horas de soporte de alto costo.

### Conexión con OKRs de Compañía
* **Objetivo Estratégico (O1):** Acelerar la activación de nuevos clientes B2B reduciendo la fricción operativa en los primeros 30 días.
  * **KR1:** Reducir el *Time-to-Value* (desde firma de contrato hasta primera transacción real) de **12 días a ≤ 5 días**.
  * **KR2:** Incrementar la tasa de conversión de cuentas registradas a cuentas activas del **68% al 83%**.
  * **KR3:** Disminuir en un **60%** las horas hombre del equipo de Operaciones dedicadas a revisión manual de documentos KYC.

---

## 2. Diagnóstico del Problema y Evidencia Actual

A partir del análisis de cohortes en BigQuery y 12 entrevistas con clientes recientes y ejecutivos de Customer Success, se identificaron tres dolores principales:

1. **Abandono temprano por fricción documental (32% de Drop-off):** Se exige cargar el 100% de la documentación legal y bancaria antes de permitir al usuario explorar el dashboard o configurar su cuenta.
2. **Validación manual en silos:** El equipo de Riesgo/Compliance revisa archivos PDF enviados por correo electrónico, generando un tiempo muerto promedio de 72 horas por solicitud.
3. **Falta de visibilidad para el cliente:** El usuario no sabe en qué estado está su aprobación ni qué documento falta, generando 3.4 tickets de soporte por cada nuevo cliente.

---

## 3. Propuesta de Solución (Enfoque Iterativo)

En lugar de construir un sistema monolítico de 4 meses, se propone un despliegue en dos fases validadas mediante experimentos:

### Fase 1: Onboarding Progresivo + Sandbox Inmediato (Semanas 1–4)
* Permitir acceso inmediato a un entorno de prueba (*Sandbox*) tras validar el correo corporativo.
* Dividir el formulario KYC en 3 pasos simples con guardado automático y feedback visual en tiempo real.
* **Hipótesis:** *Si permitimos explorar la plataforma y completar el registro por etapas, reduciremos el abandono inicial en al menos 10 puntos porcentuales.*

### Fase 2: Integración OCR y Validación Automatizada (Semanas 5–8)
* Integración vía API con proveedor de validación de identidad/sociedades y lectura automática de documentos tributarios.
* Creación de una cola de excepciones para que Operaciones solo revise manualmente el ~15% de casos con alertas de riesgo.

---

## 4. Evaluación Financiera (Business Case Simplificado)

### Supuestos Base (Línea Base Actual)
* **Nuevos registros B2B / mes:** 150 empresas.
* **Tasa de activación actual:** 68% (102 clientes activos/mes).
* **Ticket promedio (ARPU):** $450 USD / mes.
* **LTV promedio (24 meses):** $10,800 USD.
* **Costo operativo actual por alta manual:** 2.5 horas ($75 USD/alta) = $11,250 USD/mes.

### Proyección de Impacto (Escenario Conservador: +15% activación y -60% carga manual)

| Métrica Financiera | Estado Actual (Baseline) | Escenario Proyectado (Post-Fase 2) | Delta / Impacto Mensual |
| :--- | :---: | :---: | :---: |
| **Clientes Activados / mes** | 102 | 125 | **+23 clientes/mes** |
| **Nuevo MRR Incremental** | $45,900 USD | $56,250 USD | **+$10,350 USD / mes** |
| **ARR Incremental (12 meses)** | — | — | **+$124,200 USD / año** |
| **Costo Operativo KYC / mes** | $11,250 USD | $4,500 USD | **+$6,750 USD ahorro/mes** |
| **Beneficio Neto Mensual** | — | — | **+$17,100 USD / mes** |

### Inversión Estimada y Retorno (ROI)
* **Costo de Desarrollo (1 Squad por 2 sprints / 1 mes):** ~$28,000 USD.
* **Costo recurrente API validación externa:** ~$1,200 USD / mes.
* **Payback Period (Recuperación de inversión):** **~1.8 meses** tras el lanzamiento completo.
* **ROI a 12 meses:** **> 380%**.

---

## 5. Value Delivery Metrics (Tablero de Seguimiento del Squad)

Para evitar que el equipo se enfoque únicamente en entregar código (*outputs*), el Product Coach establece un tablero dual que cruza eficiencia de flujo (Jira) con impacto real (BigQuery):

| Categoría | Métrica | Fuente | Frecuencia | Objetivo |
| :--- | :--- | :--- | :--- | :--- |
| **Outcome / Negocio** | *Time-to-Value* (Registro → 1ra transacción) | BigQuery | Semanal | ≤ 5 días |
| **Outcome / Negocio** | Tasa de completitud de flujo KYC (Funnel) | BigQuery / Analytics | Semanal | ≥ 83% |
| **Eficiencia Operativa** | % de altas aprobadas sin intervención manual | Backoffice / Logs | Quincenal | ≥ 85% |
| **Flujo del Squad (Flow)** | *Cycle Time* de historias de usuario | Jira | Por Sprint | ≤ 4 días |
| **Salud / Calidad** | Tasa de errores en carga de documentos | Logs API | Semanal | < 2% |

---

## 6. Matriz de Riesgos y Mitigación

| Riesgo Identificado | Probabilidad | Impacto | Plan de Mitigación |
| :--- | :---: | :---: | :--- |
| **Falsos positivos en aprobación automática (Riesgo Compliance)** | Media | Alto | Implementar reglas estrictas de umbral de confianza; cualquier duda deriva automáticamente a revisión humana. |
| **Latencia o caída del proveedor externo de OCR** | Baja | Medio | Diseñar flujo asíncrono con reintentos automáticos y respaldo manual para no bloquear al usuario. |
| **Resistencia del equipo de Operaciones al nuevo flujo** | Media | Medio | Involucrar al líder de Operaciones desde el Discovery y co-diseñar la nueva interfaz de revisión de excepciones. |

# Framework de Continuous Discovery, Priorización y Experimentación

**Autor:** Nelson Aguayo (Product Coach)  
**Propósito:** Dotar a los Product Managers y tríos de producto (PM + Product Designer + Tech Lead) de un sistema práctico para reducir la incertidumbre antes de comprometer capacidad de ingeniería.

---

## 1. De "Tomadores de Pedidos" a "Exploradores de Oportunidades"

El error más común en equipos en transformación es saltar directamente de una idea o solicitud de stakeholder a escribir historias de usuario en Jira. Como Product Coach, instalo el uso de **Opportunity Solution Trees (OST)** (basado en Teresa Torres) para conectar visualmente:

1. **Outcome Deseado (OKR):** La métrica de negocio o comportamiento que queremos mover (ej. *Aumentar activación B2B del 68% al 83%*).
2. **Oportunidades (Dolores / Necesidades):** Problemas reales detectados en investigación con usuarios (ej. *"Los representantes legales no tienen a mano las escrituras al momento de registrarse"*).
3. **Soluciones Candidatas:** Múltiples formas de resolver una misma oportunidad (evitando enamorarse de la primera idea).
4. **Experimentos de Validación:** Pruebas rápidas y baratas para validar los supuestos más riesgosos de cada solución antes de desarrollarla.

---

## 2. Matriz de Priorización Basada en Evidencia (ICE Ajustado por Riesgo)

Para ayudar a los PMs a decir "no" o "todavía no" con argumentos objetivos frente a stakeholders, se estandariza una matriz de priorización quincenal.

| Iniciativa / Oportunidad | Impacto en OKR (1-10) | Confianza / Evidencia (1-10) | Facilidad / Esfuerzo Inverso (1-10) | Score ICE | Nivel de Evidencia Actual | Decisión Recomendada |
| :--- | :---: | :---: | :---: | :---: | :--- | :--- |
| **1. Acceso Sandbox inmediato sin KYC previo** | 9 | 8 | 8 | **7.2** | Datos BigQuery (32% drop-off) + 12 entrevistas. | **Aprobado para MVP (Fase 1)** |
| **2. Guardado progresivo de formulario KYC** | 8 | 9 | 7 | **7.1** | Logs de abandono por campo + benchmark UX. | **Aprobado para MVP (Fase 1)** |
| **3. Integración OCR automático de escrituras** | 9 | 6 | 5 | **5.4** | Prueba de concepto técnica pendiente con proveedor. | **Spike Técnico + PoC (1 semana)** |
| **4. App móvil nativa para aprobación de pagos** | 6 | 3 | 2 | **2.2** | Solicitud aislada de 1 cliente enterprise sin datos de uso móvil. | **Descartado / Backlog frío** |

> **Regla de Coaching:** Si una iniciativa tiene alto impacto potencial (`≥ 8`) pero baja confianza (`≤ 4`), **no entra a desarrollo**. Entra a un ciclo corto de *Discovery* para subir su nivel de evidencia.

---

## 3. Diseño de Experimentos y Validación de Hipótesis

Antes de construir código de producción, el squad identifica el supuesto más crítico (*Leap of Faith Assumption*) en cuatro dimensiones: **Valor** (¿lo usarán?), **Usabilidad** (¿saben cómo usarlo?), **Factibilidad** (¿podemos construirlo?) y **Viabilidad de Negocio** (¿es rentable y cumple regulación?).

### Catálogo de Experimentos Rápidos (Menos de 1 Semana)

| Tipo de Experimento | Qué Valida | Tiempo / Costo | Ejemplo Aplicado al Caso NexaPay B2B |
| :--- | :--- | :---: | :--- |
| **Entrevistas de Problema** | Deseabilidad y frecuencia del dolor. | 3–5 días / Muy bajo | Entrevistar a 10 empresas que abandonaron el registro en los últimos 30 días. |
| **Prototipo Clickable (Figma / IA)** | Usabilidad y comprensión del flujo. | 2–3 días / Bajo | Testear el nuevo onboarding en 3 pasos con 6 usuarios reales midiendo tasa de éxito sin ayuda. |
| **Fake Door / Prueba de Demanda** | Interés real antes de desarrollar. | 1–2 días / Muy bajo | Botón *"Probar entorno Sandbox ahora"* en el registro para medir cuántos usuarios hacen clic antes de construir la integración completa. |
| **Concierge / Mago de Oz** | Viabilidad operativa y valor percibido. | 1 semana / Bajo | Simular la aprobación rápida manualmente detrás de escena para 15 clientes piloto y medir si completan su primera transacción antes. |

---

## 4. Ficha Estándar de Experimento (Experiment Card)

Cada experimento del squad se documenta en una ficha de 1 página para fomentar la disciplina científica y el aprendizaje compartido:

* **Hipótesis:** *Creemos que [al permitir el acceso al Sandbox antes de completar el KYC legal] para [nuevos clientes B2B registrados], lograremos [aumentar el porcentaje de empresas que completan la carga documental en los primeros 3 días].*
* **Métrica Principal de Validación:** % de usuarios que inician la carga de documentos tras explorar el Sandbox.
* **Criterio de Éxito (Umbral Go/No-Go):** Validada si **≥ 45%** de los usuarios del grupo piloto completan el paso 2 dentro de 72 horas (vs. 28% actual).
* **Duración y Muestra:** 10 días hábiles o mínimo 60 registros nuevos (A/B test 50/50).
* **Decisión Post-Experimento:**
  * *Si supera el umbral:* Escalar al 100% de tráfico y pasar a Fase 2.
  * *Si queda entre 30% y 44%:* Iterar mensajes de onboarding y repetir prueba.
  * *Si es < 30%:* Pivotar enfoque y entrevistar a usuarios del grupo de prueba.

---

## 5. Rituales de Discovery del Squad (Cadencia Semanal)

1. **Martes — Touchpoint con Usuarios (2 hrs):** Al menos 2 entrevistas o pruebas de usabilidad semanales con participación rotativa del Tech Lead y Product Designer junto al PM.
2. **Jueves — Síntesis y Actualización de OST (45 min):** Revisión de aprendizajes de la semana (apoyados por síntesis asistida con IA) y ajuste de hipótesis.
3. **Viernes — Demo de Aprendizajes (15 min):** En la *Sprint Review*, el squad no solo muestra código terminado, sino también **hipótesis invalidadas** (celebrando el ahorro de tiempo de desarrollo al descubrir temprano qué no funciona).

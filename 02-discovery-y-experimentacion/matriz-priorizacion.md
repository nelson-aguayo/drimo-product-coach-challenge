# Modelo de Priorización Conectado a Métricas de Valor (RICE + Gate de Evidencia)

**Autor:** Nelson Aguayo (Product Coach)  
**Propósito:** Estandarizar un mecanismo transparente y objetivo para que los Product Managers prioricen oportunidades en el backlog, gestionen expectativas con stakeholders y vinculen cada decisión a OKRs estratégicos.

---

## 1. Fórmula y Criterios de Evaluación (Modelo RICE Adaptado)

Para evitar discusiones subjetivas, cada oportunidad validada se evalúa bajo cuatro variables cuantificables:

$$\text{Score RICE} = \frac{\text{Reach (Alcance)} \times \text{Impact (Impacto)} \times \text{Confidence (Confianza)}}{\text{Effort (Esfuerzo en Persona-Semanas)}}$$

### Escala Estandarizada para NexaPay B2B

| Variable | Definición Operativa | Escala / Guía de Puntuación |
| :--- | :--- | :--- |
| **Reach (Alcance)** | Número de clientes o transacciones impactadas en un trimestre (90 días). | Dato real extraído de BigQuery (ej. `450` empresas nuevas/trimestre). |
| **Impact (Impacto)** | Contribución directa al OKR principal del squad (activación, retención o ahorro operativo). | • **3.0** = Masivo (mueve el KR en >15%)<br>• **2.0** = Alto (mueve el KR en 8–15%)<br>• **1.0** = Medio (mueve el KR en 3–7%)<br>• **0.5** = Bajo (<3%) |
| **Confidence (Confianza)** | Nivel de certeza respaldado por evidencia empírica (no intuición). | • **100%** = Datos cuantitativos + experimento/prototipo validado<br>• **80%** = Datos cuantitativos + entrevistas de usuarios<br>• **50%** = Solo entrevistas o benchmark sin datos propios<br>• **20%** = Intuición / solicitud aislada (*Bloqueado para desarrollo*) |
| **Effort (Esfuerzo)** | Tiempo total estimado del equipo (Producto, Diseño, Ingeniería) en persona-semanas. | Número entero o decimal (ej. `2` persona-semanas = 1 sprint de 2 personas). |

---

## 2. Aplicación Práctica: Backlog Priorizado Squad Onboarding (Q1)

| Ranking | Iniciativa / Oportunidad | OKR Vinculado | Reach (Trimestral) | Impact | Confidence | Effort (Pers-Sem) | Score RICE | Decisión del PM |
| :---: | :--- | :--- | :---: | :---: | :---: | :---: | :---: | :--- |
| **#1** | **Acceso Sandbox inmediato sin KYC previo** | KR2 (+15% conversión) | 450 | 3.0 | 80% | 3.0 | **360** | **Entra a Sprint 1 (MVP)** |
| **#2** | **Guardado progresivo de formulario KYC** | KR2 (+15% conversión) | 450 | 2.0 | 90% | 2.5 | **324** | **Entra a Sprint 1 (MVP)** |
| **#3** | **Notificaciones automáticas de estado de revisión** | KR3 (-60% tickets soporte) | 300 | 1.5 | 80% | 2.0 | **180** | **Entra a Sprint 2** |
| **#4** | **Integración OCR automático de escrituras** | KR1 (TTV ≤ 5 días) | 450 | 3.0 | 50% | 6.0 | **112.5** | **Discovery / PoC Técnico** *(Subir confianza antes de desarrollar)* |
| **#5** | **Portal de referidos B2B** | Adquisición (Fuera de foco) | 100 | 1.0 | 20% | 4.0 | **5** | **No hacer en Q1** |

---

## 3. Reglas de Gobernanza para el Uso de la Matriz
1. **La matriz informa, el PM decide:** El *Score RICE* ordena la conversación, pero el Product Manager conserva el criterio final para considerar dependencias técnicas, cumplimiento regulatorio o ventanas comerciales.
2. **Umbral mínimo de confianza (`≥ 80%`):** Ninguna iniciativa con confianza igual o inferior al `50%` pasa a desarrollo productivo. Primero debe pasar por un experimento rápido de Discovery para elevar su evidencia.
3. **Revisión con Stakeholders (Transparency Ritual):** En la sesión mensual de alineamiento de portafolio, el PM muestra esta tabla completa. Si un stakeholder pide adelantar una iniciativa de bajo puntaje, la conversación se centra en qué iniciativa de mayor impacto acepta sacrificar (*trade-off explícito*).

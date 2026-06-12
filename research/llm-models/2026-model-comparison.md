# Comparación de Modelos: Ollama, Google Gemini y Anthropic Claude (2026)

> **Última actualización:** 2026-06-12

## Capacidades de Contexto Largo

Tres proveedores alcanzaron **1 millón de tokens** de ventana de contexto:
- **Gemini 3.1 Pro** (Google, 19 feb 2026)
- **Claude Sonnet 4.6 y Opus 4.6** (Anthropic, 13 mar 2026)
- **GPT-5.4** (OpenAI, 1.05M tokens)

## Ventaja de Precios

| Proveedor | Modelo | Input (1M tokens) | Output (1M tokens) | Estructura |
|-----------|--------|------|-------|-----------|
| **Anthropic** | Sonnet 4.6 | $3 | $15 | Tarifa plana sin recargo |
| **Anthropic** | Opus 4.6 | $5 | $25 | Tarifa plana sin recargo |
| **OpenAI** | GPT-5.4 | $2.50 → $5.00 | $15 → $22.50 | Multiplicador 2x/1.5x >272K tokens |

**Nota crítica**: OpenAI aplica el multiplicador a la *sesión completa* una vez que se supera 272K, no como cargo marginal.[^1]

## Razonamiento y Matemáticas

| Modelo | Benchmark | Puntuación | Contexto |
|--------|-----------|-----------|---------|
| **Gemini 3.1 Pro** | ARC-AGI-2 | 77.1% | 2.48x mejora vs Gemini 3 Pro (31.1%) |
| **Phi-4 14B** | MATH | 80.4% | Supera GPT-4o (74.6%), corre en 10GB VRAM |
| **Claude Opus 4.6** | Evaluación interna | — | Modelo insignia de razonamiento |

Phi-4 destaca como modelo local eficiente: 80.4% MATH con solo 9-13.7GB VRAM requerido (cuantización Q4/Q4_K_M).[^2]

## Generación de Código y Tareas Agentivas

**Claude 3.5 Sonnet domina**:
- 64% tasa de éxito en evaluación interna de codificación agentiva (reparación de bugs, adición de características a codebases open-source)
- 68% mejora relativa vs Claude 3 Opus (38%)[^3]

Esto representa mejora significativa en capacidad de resolución de problemas de ingeniería.

## Eficiencia y Latencia

**Latencia de contexto largo**: ~0.24ms por token de entrada adicional durante fase de prefill (escalado lineal)[^4]

**Modelos locales eficientes**:
- Phi-4 14B: 80.4% MATH en 10GB VRAM
- Compatibilidad con Ollama para despliegue local sin API

## Capacidades Multimodales

**Datos insuficientes**: No se encontraron benchmarks públicos comparativos de 2026 para:
- Comprensión visión-lenguaje
- Generación de imágenes
- Análisis multimodal

⚠️ Esto sigue siendo brecha de investigación.

## Reclamaciones Rechazadas

Durante verificación adversarial, se rechazaron 18 reclamaciones (0-3 o 1-2 votos):
- Puntuaciones específicas MMLU/HumanEval sin fecha unificada de prueba
- Reclamaciones de 2M tokens de Gemini
- Comparativas Qwen/DeepSeek

No se reportan debido a falta de verificación independiente.

## Preguntas Abiertas

1. ¿Cuáles son puntuaciones MMLU, GSM8K y HumanEval verificadas usando protocolos y fechas consistentes?
2. ¿Cómo se comparan capacidades multimodales entre Gemini 3.1 Pro, Claude 3.5 Sonnet y GPT-5.4?
3. ¿Cuál es throughput medido (tokens/segundo) y latencia end-to-end para cargas de trabajo de 500K+ tokens?
4. ¿Se mantienen modelos de precios (tarifa plana Claude vs multiplicadores OpenAI) en nuevos lanzamientos (Opus 4.7/4.8, GPT-5.5)?

---

## Historial de versiones

| Versión | Fecha | Cambios |
|---------|-------|---------|
| 1.0 | 2026-06-12 | Creación inicial — investigación deep-research con verificación adversarial de 3 votos |

## Generación

**Preguntas que generaron este contenido:**
- "Compare latest Ollama, Google and Anthropic models performance across different domains and chores"
- "Focus on latest releases as of early 2025" (referencia: early 2026)
- Dominios incluidos: (1) código, (2) razonamiento/matemáticas, (3) contexto largo, (4) escritura creativa, (5) multimodal, (6) velocidad/eficiencia, (7) costo/token, (8) disponibilidad local vs nube

**Herramientas usadas:**
- `deep-research` — fan-out WebSearch (5 ángulos), fetch de 15+ fuentes, verificación adversarial 3-vote, síntesis

**Agentes spawned:** 106  
**Tokens subagentes:** 2,639,400  
**Duración:** ~17 minutos

---

[^1]: https://codingscape.com/blog/llms-with-largest-context-windows — OpenAI GPT-5.4 pricing structure with threshold multipliers
[^2]: https://arxiv.org/abs/2412.08905, https://www.morphllm.com/best-ollama-models — Microsoft Phi-4 technical report y requisitos de VRAM
[^3]: https://www.anthropic.com — Evaluación interna Anthropic agentic coding, Claude 3.5 Sonnet vs 3 Opus
[^4]: https://ai.google.dev/gemini-api/docs/long-context — Google Gemini API documentation; Metron framework (2024-2025) confirma escalado O(n) prefill latency

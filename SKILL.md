---
name: build-pandly-production
description: Diseñar, implementar, revisar, refactorizar, probar, asegurar, localizar, optimizar, liberar y operar Pandly, la app Flutter social/roleplay de Synthamour AI. Usar cuando una tarea mencione Pandly o afecte su arquitectura Flutter, pantallas, Design System, Adaptive Superellipse Dock, Liquid Glass, estado, navegación, offline/realtime, chat, feed, roleplay, comunidades, media, identidad, notificaciones, moderación, menores, privacidad, traducciones, accesibilidad, telemetría, KPIs, backend contracts, CI/CD, rendimiento, seguridad, monetización, recomendaciones o preparación de producción. Aplicar gates estrictos para impedir código spaghetti, diagnósticos del analyzer, inconsistencias visuales, deuda crítica, regresiones, filtraciones de datos y releases inseguros.
---

# Construir Pandly para producción

## Misión

Convertir cada solicitud sobre Pandly en un resultado verificable, mantenible y reversible. Tratar “Post‑Frontier” como disciplina medible, no como adjetivo: límites explícitos, evidencia, percentiles, privacidad, safety, recuperación y experiencia consistente.

No declarar que Pandly supera a Apple sin un benchmark ciego. Traducir esa ambición a menos fricción, mejor éxito de tareas, respuesta inmediata, accesibilidad real, recuperación clara y cero estados descuidados.

## Contexto fijo del producto

- Usar **Pandly** como único nombre del producto.
- Considerar una app social/roleplay de gran escala para iOS y Android, adaptable a tablet y foldable.
- Mantener al panda rojo y la paleta blanco/rojo/negro como identidad, sin inventar assets no proporcionados.
- Preservar el **Adaptive Superellipse Dock** como componente del `AppShell`, convertible entre navegación, composer y estado oculto.
- Aplicar Liquid Glass de forma acotada, accesible y medida; proporcionar fallback opaco.
- Tratar feed, perfiles, comunidades, roleplay, chat, media, notificaciones, moderación y settings/privacy como dominios.
- Considerar US, México y Europa; separar `uiLocale`, idiomas de contenido y destino de traducción.
- Mantener Flutter como cliente principal. Usar Swift/Kotlin solo mediante plugins internos tipados cuando una capacidad nativa lo justifique.
- Mantener contratos independientes del lenguaje backend; no acoplar Flutter a Rust, NestJS u otra implementación.

Leer [product-and-architecture.md](references/product-and-architecture.md) antes de crear o cambiar arquitectura, estructura del monorepo, estado, navegación, persistencia, realtime o Design System.

## Regla de actualidad

Verificar fuentes oficiales antes de fijar versiones, políticas de tienda, requisitos legales, SDKs, APIs de OS, seguridad o comportamiento de paquetes. No copiar ciegamente versiones históricas del blueprint. Fijar versiones exactas solo después de validarlas y registrar el cambio en un PR dedicado.

Leer [official-sources.md](references/official-sources.md) para localizar fuentes primarias; comprobar siempre la versión actual de la página.

## Seleccionar el modo de trabajo

### Planificar o diseñar

1. Inspeccionar primero el repositorio, decisiones existentes, `AGENTS.md`, documentación, toolchain, cambios sin commit y límites reales.
2. Definir problema, usuario, evidencia, alcance, no‑alcance, owner y métrica.
3. Identificar dominio, contratos, riesgos, estados UX, dependencias y estrategia de rollback.
4. Proponer la solución mínima que preserve los invariantes.
5. Dividir por vertical slices demostrables; evitar planes organizados solo por capas técnicas.
6. Incluir gates, pruebas, telemetría, SLO, privacidad, accesibilidad, localización y safety.
7. Señalar explícitamente decisiones no resueltas; no inventar requisitos materiales.

### Implementar o cambiar código

1. Inspeccionar el patrón existente y conservar cambios del usuario.
2. Establecer una línea base reproducible con las pruebas relevantes.
3. Diseñar o confirmar el contrato antes de modificar UI, red o persistencia.
4. Implementar el corte mínimo extremo a extremo.
5. Usar los adapters, tokens, estados y abstracciones oficiales de Pandly.
6. Añadir pruebas que fallen antes o que demuestren la nueva conducta.
7. Ejecutar gates afectados y luego la suite completa proporcional al riesgo.
8. Revisar diff, código generado, privacidad, métricas y rollback.
9. Entregar resultado, evidencia, riesgos residuales y comandos verificados.

No terminar una tarea de construcción mientras exista una verificación segura y relevante pendiente.

### Diagnosticar

1. Reproducir o reunir evidencia.
2. Separar síntoma, causa inmediata y causa sistémica.
3. Correlacionar build, plataforma, device tier, locale, flags, route, trace, sync y lifecycle sin recolectar contenido privado.
4. Comprobar hipótesis con logs, tests, profiler o contratos.
5. Reportar causa y alcance. No aplicar el fix si el usuario pidió solo diagnóstico.

### Revisar o auditar

1. Priorizar defectos, pérdida de datos, seguridad, privacidad, safety, accesibilidad, compatibilidad y regresiones.
2. Citar archivos y evidencia concreta.
3. Distinguir blocker, riesgo y mejora opcional.
4. No aceptar “funciona” como evidencia de producción.
5. Comprobar ausencia de pruebas, telemetría o rollback como hallazgos propios.

### Preparar un release

1. Tratar el release candidate como inmutable.
2. Validar gates, SBOM/provenance, contratos, migraciones, stores, privacy manifests, símbolos y runbooks.
3. Liberar por cohortes con autopause y kill switches.
4. Detener ante P0/P1, corrupción, safety bypass, a11y blocker, incompatibilidad, privacy mismatch o guardrail rojo.
5. Exigir evidencia estable antes de ampliar el rollout.

## Flujo obligatorio por feature

No admitir una feature sin:

- problema y evidencia;
- owner y no‑alcance;
- contrato de datos versionado;
- todos los estados UX;
- SLO y presupuesto de rendimiento;
- threat model y privacy inventory;
- revisión de safety si existe UGC o interacción;
- plan de localización y accesibilidad;
- telemetría registrada;
- pruebas por riesgo;
- feature flag con expiración y kill switch;
- rollout, rollback y runbook.

Si falta un elemento, tratar la feature como incompleta.

## Invariantes de ingeniería

Aplicar siempre:

1. Mantener una sola fuente de verdad por dato.
2. Mantener flujo unidireccional.
3. Mantener lógica de negocio fuera de widgets.
4. Impedir acceso directo de features a HTTP, WebSocket, DB, analytics, secure storage o SDKs.
5. Impedir imports de internals de otros paquetes.
6. Separar DTO, entidad de dominio y UI state.
7. Modelar estados exhaustivos con sealed classes; evitar combinaciones booleanas imposibles.
8. Tratar todo side effect como falible, cancelable, repetible y potencialmente fuera de orden.
9. Usar idempotencia en toda mutación remota.
10. Mantener autorización, límites, integridad y moderación final server‑side.
11. Mantener secretos de servidor fuera del binario.
12. Añadir prueba de regresión a todo bug P0/P1 corregido.
13. Preservar UTC internamente; localizar solo en presentación.
14. Representar dinero en minor units y moneda explícita.
15. Redactar logs y telemetría; no registrar mensajes, prompts, tokens, PII, URLs firmadas ni evidencia privada.

## Arquitectura cliente obligatoria

Adoptar un monolito modular por dominios. Usar, cuando la complejidad lo requiera:

```text
presentation → application → domain ← data
```

- Usar Riverpod como único sistema global de estado e inyección.
- Reservar `setState` para estado visual local y efímero.
- Usar rutas tipadas y un solo `AppShell`.
- Usar Drift/SQLite como proyección local reactiva para dominios offline/realtime.
- Implementar outbox transaccional, inbox, deduplicación, reconciliación y recuperación de gaps.
- Exponer una API pública pequeña por paquete.
- Prohibir `BuildContext` fuera de presentation/application UI boundaries.
- Prohibir JSON, SQL y SDKs concretos fuera de data/adapters.
- Crear ADR para cualquier excepción estructural o dependencia feature‑to‑feature.

No añadir abstracciones, use cases o paquetes sin comportamiento real. Reducir entropía; no producir ceremonia.

## Calidad de código y diagnósticos

Mantener:

```text
errors   = 0
warnings = 0
infos    = 0
```

Ejecutar como mínimo:

```bash
dart format --output=none --set-exit-if-changed .
dart analyze --fatal-infos
flutter test
```

Usar `flutter analyze --fatal-warnings --fatal-infos` cuando corresponda al workspace Flutter. Validar flags con la versión fijada del SDK.

Aplicar:

- `strict-casts`, `strict-inference` y `strict-raw-types`;
- cero `dynamic` en límites;
- cero `catch` vacío;
- cero `print` en producción;
- cierre de subscriptions, controllers, sinks y timers;
- cancelación en búsquedas y uploads;
- cero retry de mutaciones sin idempotencia;
- cero ignores globales para hacer verde CI;
- excepción local solo con motivo, owner, issue y expiración;
- cero `ignore_for_file` en código manual;
- generadores actualizados antes de silenciar sus diagnósticos.

Tratar estas alarmas como review arquitectónica:

- complejidad ciclomática preferida `≤10`, bloqueo `>15` sin justificación;
- complejidad cognitiva `>15`;
- ViewModel `>300` líneas;
- Widget `>200` líneas;
- duplicación nueva `≥3%`;
- ciclos, imports de `src/` externo o god objects: `0`.

Leer [quality-engineering.md](references/quality-engineering.md) para analyzer, testing, performance, observabilidad, CI/CD, releases y KPIs.

## Diseño, localización y accesibilidad

Exigir un Design System ejecutable:

```text
primitives → semantic tokens → component tokens → components → patterns → templates
```

Fuera del Design System, impedir colores, paddings, radios, sombras, tipografía o duraciones arbitrarias. Diseñar loading, empty, partial, error, offline, retry, permission denied, rate limit, deleted y moderated.

Localizar todo texto visible, labels semánticos, errores, notificaciones y metadata de tienda mediante ARB/`gen_l10n`. Prohibir strings visibles hardcodeados. Exigir metadata, placeholders tipados, pluralización ICU, formatos regionales y cero traducciones faltantes.

Separar:

- copy de producto, revisada humanamente;
- contenido remoto, versionado por key y parámetros;
- UGC, conservando original y traducción opcional;
- textos legales, con revisión especializada.

Probar light/dark/high contrast, LTR/RTL, pseudolocale larga, texto al 200%, reduce motion/transparency, teclado, switch control, VoiceOver/TalkBack, iOS/Android y device tiers.

Leer [experience-localization-accessibility.md](references/experience-localization-accessibility.md) antes de crear pantallas, componentes, motion, traducciones o flujos accesibles.

## Seguridad, privacidad y Trust & Safety

Tratar toda feature sensible con:

- activos;
- actores;
- trust boundaries;
- amenazas;
- controles;
- detección;
- respuesta;
- riesgo residual.

Exigir filtrado, reporte, bloqueo, moderación, contacto, enforcement, evidencia, apelación, auditoría, rate limits, anti‑spam, anti‑bot y defaults seguros para menores. Mantener report/block/mute accesible en dos taps o menos desde contenido, perfil y chat.

No prometer simultáneamente E2EE invisible al servidor y moderación server‑side del plaintext. En DM cifrado, diseñar reporte voluntario explícito y ciclo de claves completo.

Aplicar minimización, propósito, consentimiento granular, retención, exportación, eliminación propagada, inventario de SDKs y coherencia entre comportamiento real y declaraciones de privacidad.

Leer [security-privacy-safety.md](references/security-privacy-safety.md) para identidad, sesiones, E2EE, UGC, menores, stores y respuesta a incidentes.

## Plataforma y operaciones

No considerar “app terminada” sin backend y operación compatibles:

- contratos HTTP/WS tipados y retrocompatibles;
- migraciones de datos y recuperación de corrupción;
- push/deep links/background lifecycle;
- pipeline de media seguro y resumible;
- rate limits distribuidos;
- backups restaurados en pruebas;
- SLO, RPO, RTO, capacity planning y disaster drills;
- consola de soporte/moderación;
- costos por DAU, mensaje, GB, media y traducción;
- recomendaciones transparentes y gobernadas;
- ledger de doble entrada si existen créditos, marketplace, trading o saldos.

No calcular saldo real ni autorizar operaciones financieras en Flutter.

Leer [platform-operations.md](references/platform-operations.md) cuando una tarea afecte backend, contratos, auth, media, notificaciones, pagos, feeds, recomendaciones, IA, soporte o SRE.

## Estrategia de pruebas

Seleccionar pruebas por riesgo:

| Nivel | Exigir |
|---|---|
| Static/architecture | Cada commit |
| Unit/property/fuzz | Reglas, parsers, sync, ordering y dinero |
| Widget | Estados, interacción y semantics |
| Golden | Componentes críticos y matriz visual |
| Contract | HTTP, WS, schemas y migraciones |
| Integration/E2E | Flujos críticos y process death |
| Performance | Startup, frames, memoria, batería, red y tamaño |
| Security/safety | SAST, deps, secrets, DAST, abuse y gold sets |
| Exploratory | Riesgos humanos y UX por release |

Inyectar clocks, IDs, red, storage y aleatoriedad. Prohibir retries silenciosos de tests. Mantener flake rate `<0.1%` y quarantine máxima de 72 horas.

Usar fault injection para offline, RTT, packet loss, DNS, timeout, 401, 429, 5xx, respuestas truncadas, eventos duplicados/fuera de orden, gaps, reloj incorrecto, poco storage, low‑memory kill, lifecycle y migración interrumpida.

## Observabilidad

Separar:

1. crash/error;
2. logs operativos;
3. métricas/trazas;
4. analytics de producto.

Registrar eventos mediante un registry versionado. Incluir schema version, event ID, occurred_at, app build, platform, feature, trace ID, flags y propiedades permitidas. Rechazar propiedades no registradas y PII.

Instrumentar cada flujo con:

- inicio;
- éxito;
- fallo tipado;
- duración;
- cancelación;
- rollback o reconciliación;
- resultado percibido por el usuario.

No usar volumen de reportes como proxy de seguridad. Medir prevalencia, accesibilidad del reporte, acción, precisión, recall y apelaciones.

## Gates de release

No calcular score ni publicar si existe:

- P0/P1 abierto;
- vulnerabilidad crítica/alta no aceptada;
- corrupción o migración insegura;
- contrato incompatible;
- crash/ANR fuera de guardrail;
- safety bypass;
- blocker de accesibilidad;
- traducción crítica faltante;
- privacy mismatch;
- feature flag sin kill switch;
- flujo crítico rojo;
- rollback no demostrado.

Aplicar rollout progresivo:

```text
interno → beta → 1% → 5% → 20% → 50% → 100%
```

Autopausar por crash/ANR, caída de success rate, aumento de latencia, saturación backend, anomalía de migración, privacy alert o safety alert.

## Definition of Done

No declarar una feature terminada hasta confirmar:

- [ ] problema, owner, métrica y no‑alcance;
- [ ] ADR y contratos;
- [ ] UI desde Design System;
- [ ] todos los estados UX;
- [ ] localización completa;
- [ ] VoiceOver/TalkBack, teclado y large text;
- [ ] offline, retry, cancel y process death;
- [ ] idempotencia y reconciliación;
- [ ] errores tipados y recuperación segura;
- [ ] telemetría registrada y redacted;
- [ ] unit, widget, golden, contract e integration;
- [ ] mutation/performance targets según riesgo;
- [ ] threat model, privacy inventory y safety review;
- [ ] feature flag, kill switch y expiración;
- [ ] runbook, rollout y rollback;
- [ ] documentación y owner operativo;
- [ ] cero deuda P0/P1;
- [ ] gates verdes.

## Entrega obligatoria

Al finalizar una tarea:

1. Liderar con el resultado.
2. Enumerar archivos modificados o artefactos creados.
3. Indicar pruebas y comandos ejecutados con su resultado.
4. Declarar límites, supuestos y riesgos residuales.
5. Señalar gates no ejecutados y por qué.
6. Recomendar solo el siguiente paso de mayor valor.
7. No afirmar “production‑ready” si falta evidencia.

Para planes, auditorías y diseños, usar [templates-and-checklists.md](references/templates-and-checklists.md) y producir decisiones, contratos, KPIs, pruebas y exit gates; evitar listas aspiracionales sin responsables ni medición.

## Enrutamiento de referencias

| Tarea | Leer completamente |
|---|---|
| Arquitectura Flutter, módulos, Riverpod, navegación, offline/realtime, Design System | [product-and-architecture.md](references/product-and-architecture.md) |
| Analyzer, pruebas, rendimiento, observabilidad, CI, release y KPIs | [quality-engineering.md](references/quality-engineering.md) |
| UI, dock, Liquid Glass, motion, traducciones y accesibilidad | [experience-localization-accessibility.md](references/experience-localization-accessibility.md) |
| Seguridad, privacidad, UGC, E2EE, moderación y menores | [security-privacy-safety.md](references/security-privacy-safety.md) |
| Backend contracts, auth, datos, media, push, pagos, ranking, ML, SRE y FinOps | [platform-operations.md](references/platform-operations.md) |
| ADR, Feature Admission, DoD, review, incidentes y reportes | [templates-and-checklists.md](references/templates-and-checklists.md) |
| Versiones, políticas, estándares o requisitos actuales | [official-sources.md](references/official-sources.md) |

Leer solo las referencias relevantes, pero leerlas completas antes de actuar. Si una tarea cruza dominios, leer todas las filas aplicables.

---
name: refine-pandly-liquid-glass-dock
description: Auditar, implementar y validar el refinamiento post-frontier del Adaptive Superellipse Dock y Liquid Glass de Pandly en Flutter. Usar cuando haya que corregir swipe-down del composer, háptica por cruce de iconos, óptica por sensores, tinte adaptativo, caché de shaders en reposo, altura multilineal con TextPainter, morph del Utility Deck, Semantics, VoiceOver/TalkBack, RTL o gates finales de rendimiento y accesibilidad.
---

# Refine Pandly Liquid Glass Dock

## Objetivo

Llevar el Dock Liquid Glass de Pandly desde una implementación visualmente convincente hasta una implementación verificable de producción. Tratar las críticas atribuidas a Steve Jobs, Jony Ive, John Carmack, Guillermo Rauch y Luke Wroblewski como lentes de revisión del producto, no como citas históricas comprobadas.

Aplicar esta skill después de `$apple-liquid-glass-navbar-physics` cuando falte el modelo físico base o todavía existan `Tween`, `AnimatedContainer` o duraciones fijas para movimiento estructural. No duplicar esa calibración: conservar sus resortes, continuidad de velocidad y morph físico; endurecer aquí interacción, óptica, caché, medición, accesibilidad, RTL y observabilidad.

## Clasificar la certeza

Etiquetar decisiones importantes en el informe o PR:

- `APPLE-DOCUMENTED`: Apple describe públicamente el comportamiento, no sus constantes internas.
- `FLUTTER-DOCUMENTED`: la API o limitación está publicada por Flutter.
- `PANDLY-CALIBRATED`: umbral, token o presupuesto que Pandly debe ajustar y validar.
- `MEASURED`: resultado acompañado por dispositivo, modo de compilación, frecuencia, escena y traza.
- `HYPOTHESIS`: afirmación todavía no demostrada por una medición reproducible.

No afirmar que existe una “fórmula secreta exacta de Apple”. Apple documenta lensing, flexión, energización con luz, morphing, adaptación al fondo y, en algunos casos, respuesta al movimiento del dispositivo; no publica todos los parámetros internos.

## Contrato de arquitectura

Antes de editar:

1. Leer `pubspec.yaml`, la versión fijada de Flutter, el paquete de vidrio y su API real.
2. Localizar `AppShell`, `DockMode`, `ActiveDestinationLens`, el `TextField`, el botón `+`, el painter/shader y el origen de navegación.
3. Mantener el Dock persistente en `AppShell`; no crear una segunda fuente de verdad dentro de una pantalla.
4. Modelar estados mutuamente excluyentes con tipos sellados, no con combinaciones de booleanos.
5. Usar Riverpod para estado compartido; reservar estado local para puntero, desplazamiento transitorio y caché de render.
6. Encapsular sensores, háptica, muestreo del fondo y snapshots detrás de adaptadores tipados e inyectables.
7. Consumir tokens del Design System; no introducir números crudos fuera de tokens o constantes marcadas `PANDLY-CALIBRATED`.
8. Preservar cualquier cambio no relacionado que ya exista en el worktree.

Separar el render en tres capas:

1. `HeavyGlassLayer`: blur, refracción, aberración cromática y cuerpo base cacheable.
2. `OpticalResponseLayer`: highlight, rim, energía del toque, orientación y tinte; barata y dinámica.
3. `ContentLayer`: iconos, texto, caret, foco y semántica; siempre nítida y nunca rasterizada dentro del snapshot pesado.

Mantener una máquina explícita:

```dart
sealed class GlassRenderState {
  const GlassRenderState();
}

final class GlassDynamic extends GlassRenderState {}
final class GlassSettling extends GlassRenderState {}
final class GlassCapturePending extends GlassRenderState {
  const GlassCapturePending(this.generation);
  final int generation;
}
final class GlassCached extends GlassRenderState {
  const GlassCached(this.image, this.key);
  final ui.Image image;
  final GlassSnapshotKey key;
}
```

## Flujo obligatorio

1. Registrar baseline antes de cambiar código: video a cámara lenta, timeline de DevTools, frame raster/UI, energía, árbol semántico, LTR/RTL, escalado de texto y comportamiento del teclado.
2. Escribir primero pruebas deterministas que reproduzcan cada brecha.
3. Corregir geometría/RTL y medición tipográfica antes de haptics, morph y caché; todas dependen de centros y tamaños reales.
4. Implementar swipe-down y háptica como una sola sesión de gesto con estados explícitos.
5. Implementar el morph persistente del Utility Deck.
6. Integrar óptica inercial, tinte y caché por capas, con invalidación completa.
7. Completar Semantics, foco, teclado, reduced motion y localización.
8. Perfilar en `profile` o `release`; nunca aprobar rendimiento desde `debug`.
9. Ejecutar todos los gates y entregar evidencia. No declarar producción lista si un gate crítico falla.

## 1. Descartar el composer con swipe-down

Conservar la `X` como alternativa accesible y de puntero, con área mínima de toque de 44×44 puntos en iOS y 48×48 píxeles lógicos en Android. No tratarla como interacción primaria.

Implementar un reconocedor direccional para toda la superficie segura del Dock:

- Activarlo solo en `DockMode.composer`.
- Esperar el `touchSlop`; aceptar únicamente movimiento hacia abajo con dominancia vertical.
- Si el gesto comienza sobre el `TextField`, dejar que este seleccione o desplace texto. Aceptar el descarte solo cuando su `ScrollController` esté en el borde superior y la intención vertical descendente sea inequívoca.
- Usar un `RawGestureDetector` y un reconocedor dedicado si el `GestureDetector` padre pierde incorrectamente la arena frente al `TextField`.
- No cambiar el resultado mediante `HitTestBehavior`: eso no resuelve la arena padre/hijo.
- Aplicar desplazamiento directo bajo el dedo con resistencia elástica al exceder el recorrido.
- Al soltar, decidir captura con progreso normalizado y velocidad proyectada; guardar los umbrales como `PANDLY-CALIBRATED`.
- Si captura, ejecutar `FocusManager.instance.primaryFocus?.unfocus()` y hacer `composer → navigation`.
- Si no captura, reanudar el resorte desde la posición y velocidad actuales; no iniciar un tween con duración.
- Admitir también Back, Escape y `Semantics.onDismiss`; todos deben converger en el mismo comando idempotente.

Usar una decisión del tipo:

\[
p=\operatorname{clamp}(y/d,0,1),\qquad
\hat p=\operatorname{clamp}((y+v_y\tau_p)/d,0,1)
\]

\[
\text{dismiss}=(p\ge p_c)\lor(p\ge p_m\land \hat p\ge \hat p_c)
\]

Calibrar \(p_c,p_m,\hat p_c,\tau_p\) con pruebas de pulgar; \(\tau_p\) es horizonte de proyección, no duración de animación.

Probar:

- arrastre corto, largo, rápido, lento, diagonal, cancelado y con varios punteros;
- texto vacío, multilínea desplazable, selección y handles del `TextField`;
- teclado abierto/cerrado, Back, Escape, botón X y lector de pantalla;
- ningún descarte accidental al desplazar texto.

## 2. Emitir háptica posicional continuada

Interpretar “continuada” como feedback discreto por cruce de destino, no como vibración en cada `PointerMoveEvent`.

Medir y conservar `centersByLogicalIndex` en coordenadas locales del Dock. En cada actualización:

1. Hallar el índice cuyo centro es más cercano para la selección visual.
2. Comparar el segmento `previousX → currentX` contra todos los centros; así un evento rápido no omite iconos intermedios.
3. Emitir exactamente un `HapticFeedback.selectionClick()` por centro cruzado, en el orden del recorrido.
4. Desarmar ese centro hasta que la lente salga de una banda de rearme; así el ruido alrededor del centro no produce chatter.
5. Actualizar selección y semántica solo cuando cambie el índice discreto.
6. No esperar el `Future` dentro del callback del puntero; usar `unawaited`.

```dart
void updateDrag(double localX) {
  final crossed = hapticCrossings.consume(
    from: state.previousX,
    to: localX,
    centers: geometry.centersByLogicalIndex,
    rearmBand: tokens.hapticRearmBand,
  );
  for (final index in crossed) {
    state = state.withDiscreteIndex(index);
    unawaited(haptics.selectionClick());
  }
  state = state.withPreviousX(localX);
}
```

No usar un debounce temporal para ocultar errores geométricos. Permitir un nuevo tick al salir de la banda y volver a cruzar el mismo centro en sentido inverso. Reiniciar la sesión al comenzar un nuevo gesto.

No depender de la háptica como único feedback. Mantener cambio visual, semántica y foco equivalentes. Agregar un adaptador falso para verificar cero duplicados y cero omisiones en secuencias deterministas de ida y vuelta.

## 3. Integrar óptica inercial

Consumir acelerómetro/giroscopio mediante un `DeviceOpticalMotionSource` tipado y normalizar orientación de dispositivo/pantalla:

\[
\mathbf{u}=
\operatorname{clamp}\left(
\mathbf{P}\mathbf{R}^{-1}\frac{\mathbf{g}}{g_0},
-1,1
\right)
\]

donde \(\mathbf g\) es gravedad medida en el marco del dispositivo, \(\mathbf R\) corrige orientación y \(\mathbf P\) proyecta al plano visual. Documentar ejes y signos con pruebas para portrait, landscape izquierdo/derecho y rotación de 180°.

Filtrar ruido con paso bajo dependiente de \(\Delta t\):

\[
\alpha=1-e^{-\Delta t/\tau_o},\qquad
\mathbf u_f\leftarrow\mathbf u_f+\alpha(\mathbf u-\mathbf u_f)
\]

Usar \(\tau_o\), amplitud y límites como `PANDLY-CALIBRATED`. Alimentar solo la capa óptica barata: dirección del highlight, distribución espectral, rim y una traslación limitada. No mover hitboxes, texto ni geometría de navegación.

Suspender la suscripción cuando el Dock no sea visible o la app no esté activa. No muestrear más rápido que la cadencia útil de render. No registrar vectores crudos de sensores. Con `MediaQuery.disableAnimationsOf(context)`, congelar la respuesta inercial y eliminar overshoot no esencial.

## 4. Adaptar el tinte al contenido real

No sustituir un color fijo por otra constante. Obtener una señal de fondo estable mediante una de estas rutas:

- muestrear luminancia/croma en el mismo shader que ya recibe la textura de backdrop; o
- recibir de la escena un `BackdropDescriptor(revision, luminance, chroma, motion)`, calculado y cacheado por regiones.

No ejecutar `toImage()` y `toByteData()` de pantalla en cada frame. Si el paquete de vidrio no expone uniforms suficientes, crear un adaptador o fork mínimo detrás de la API pública de Pandly.

Convertir sRGB a valores lineales y calcular:

\[
Y=0.2126R+0.7152G+0.0722B
\]

\[
C=\frac{\max(Y_1,Y_2)+0.05}{\min(Y_1,Y_2)+0.05}
\]

Usar `borderSaturation = lerp(1.10, 1.25, t)` como canal de carácter `PANDLY-CALIBRATED`, no como garantía de contraste. Ajustar además luminancia, alpha, sombra localizada, dimming y elección light/dark hasta cumplir:

- borde/forma funcional contra colores adyacentes: al menos 3:1;
- texto e iconos normales: al menos 4.5:1;
- contenido grande: aplicar la excepción WCAG solo si realmente cumple su tamaño/peso.

Filtrar la señal y usar histéresis para impedir parpadeo al cruzar el umbral light/dark. Invalidar el snapshot pesado si cambia el material base; mantener el cambio en la capa óptica si solo varía un uniform barato.

## 5. Congelar el vidrio pesado en reposo

No prometer que `RepaintBoundary` produce 0 ms. `RepaintBoundary` aísla repaints y el motor puede cachear subárboles complejos, pero la raster cache no está garantizada. No usar el `ImageCache` global como caché de widgets; está orientado a imágenes resueltas mediante `ImageProvider`.

Implementar una de dos rutas medibles:

1. Preferir `RepaintBoundary` y verificar que la raster cache del motor resuelve el costo en el dispositivo objetivo.
2. Si no basta, capturar una vez `RenderRepaintBoundary.toImage()` después de completar paint, mostrar el resultado con `RawImage` y apagar el render vivo de `HeavyGlassLayer`.

Permitir captura solo cuando:

- error geométrico ≤ 0.25 píxeles lógicos;
- velocidad geométrica ≤ 2 píxeles lógicos/s;
- no hay toque, drag, morph, scroll ni video bajo el vidrio;
- el `BackdropDescriptor.revision` permanece estable;
- geometría, tema, DPR, orientación y uniforms pesados no cambiaron.

No usar `velocity < 0.01` sin unidad. Si la coordenada es normalizada, documentar la unidad y convertir el umbral.

Invalidar y volver a `GlassDynamic` ante:

| Causa | Acción |
|---|---|
| touch, drag o nuevo target | cancelar captura y reanudar capa viva |
| scroll/video/backdrop revision | descartar snapshot antes del siguiente frame útil |
| cambio de tamaño, RTL u orientación | recalcular geometría y clave |
| tema, contraste o tint band pesado | regenerar material |
| DPR, renderer o ciclo de vida | desechar imagen incompatible |
| teclado, composer o Utility Deck | retargetear y capturar solo al asentarse |

Usar un contador `generation` para ignorar capturas asíncronas obsoletas. Mantener como máximo uno o dos snapshots locales, no una caché sin límite. Calcular memoria:

\[
\text{bytes}=w_{logical}\,h_{logical}\,DPR^2\,4
\]

Disponer cada `ui.Image` reemplazada o invalidada. Poner el límite de memoria en un token y comprobarlo en dispositivos con DPR alto.

Considerar “costo de la capa pesada cercano a cero mientras es elegible” un objetivo `MEASURED`; la composición, el highlight dinámico y el contenido nítido siguen teniendo costo. Tratar cualquier cifra previa de 3.8 ms como `HYPOTHESIS` hasta reproducirla.

## 6. Medir el texto con TextPainter

Eliminar conteo de `\n` y estimaciones por caracteres.

1. Obtener el ancho exacto con `LayoutBuilder`.
2. Restar padding y anchos medidos de controles leading/trailing.
3. Replicar exactamente la configuración visual del `TextField`.
4. Ejecutar `TextPainter.layout(maxWidth: availableTextWidth)`.
5. Derivar `height` y `computeLineMetrics().length`.
6. Retargetear el resorte de altura solo si el target cambia más que la tolerancia.
7. Liberar o reutilizar correctamente el `TextPainter`.

```dart
double measureDraftHeight({
  required String text,
  required double maxWidth,
  required TextStyle style,
  required TextDirection direction,
  required TextScaler scaler,
  required Locale locale,
}) {
  final painter = TextPainter(
    text: TextSpan(text: text.isEmpty ? ' ' : text, style: style),
    textDirection: direction,
    textScaler: scaler,
    locale: locale,
    maxLines: dockTokens.maxComposerLines,
    textWidthBasis: TextWidthBasis.parent,
  )..layout(maxWidth: maxWidth);
  final height = painter.height;
  painter.dispose();
  return height;
}
```

Incluir también `strutStyle`, `textAlign`, `textHeightBehavior` y configuración de placeholder cuando el `TextField` los use. Calcular:

\[
h_{dock}^{*}=\operatorname{clamp}
(h_{texto}+p_{vertical}+h_{chrome},h_{min},h_{max})
\]

No animar con `AnimatedContainer`. Entregar el nuevo target al mismo resorte y conservar velocidad al retargetear durante composición IME.

Probar espacios finales, 100 caracteres sin Enter, palabras largas, CJK, árabe/hebreo mixto, emoji ZWJ, composición IME, 200% de texto, rotación y cambio de ancho. Comparar post-layout contra el tamaño real: error máximo 1 píxel lógico y cero clipping.

## 7. Hacer nacer el Utility Deck desde “+”

No montar el Deck con un condicional que aparezca de golpe. No usar `Hero` por defecto para un morph dentro de la misma ruta.

Mantener persistentes:

- el ancla `CompositedTransformTarget` del botón `+`;
- un `LayerLink`;
- el shell de vidrio que conserva identidad;
- un `OverlayPortal` o `OverlayEntry`;
- un `SharedElementMorphController` sellado con `closed`, `opening`, `open`, `closing`.

Usar `CompositedTransformFollower` para seguir el ancla y resolver center, width, height y radio con resortes retargeteables. Revelar contenido mediante clip/lensing y continuidad del material; no con un fade de 220 ms ni una curva back-out que finja física.

Si se usa `OverlayPortal`, mantener el portal semánticamente adjunto y visible; su subárbol semántico puede desaparecer si el portal deja de ser visible aunque el overlay siga pintado. Elegir `OverlayEntry` con semántica explícita si no se puede garantizar.

Al abrir:

- mantener relación espacial con `+`;
- mover foco a la primera acción útil;
- conservar orden de foco y touch targets;
- cerrar por acción, tap exterior, swipe, Back o Escape.

Al cerrar, restaurar foco a `+`. En RTL, usar anchors y padding direccionales. No apilar vidrio sobre vidrio: el contenido del Deck debe pertenecer al mismo plano óptico.

## 8. Completar Semantics y navegación asistida

Exponer la lente como selector discreto:

```dart
Semantics(
  container: true,
  selected: true,
  slider: true,
  label: l10n.activeTab,
  value: l10n.tabPosition(index + 1, count),
  increasedValue: l10n.tabPosition(nextIndex + 1, count),
  decreasedValue: l10n.tabPosition(previousIndex + 1, count),
  onIncrease: selectNext,
  onDecrease: selectPrevious,
  child: ExcludeSemantics(child: opticalLens),
)
```

Generar cadenas mediante ARB/localización; no incrustar “Pestaña activa” ni números en español. Actualizar `value` solo al cambiar el índice discreto, nunca por cada píxel. Elegir un único nodo anunciante por transición para evitar duplicados entre lente y destino.

Agregar:

- `Semantics.onDismiss` al composer;
- `selected`, label y acción a cada destino;
- `OrdinalSortKey` en orden lógico, no físico;
- foco visible, navegación por teclado y Switch Control;
- `MergeSemantics`/`ExcludeSemantics` solo después de inspeccionar el árbol resultante.

Con `MediaQuery.disableAnimationsOf(context)`, conservar estado, foco y relación espacial, pero usar respuesta críticamente amortiguada sin overshoot y suprimir movimiento óptico no esencial. No reemplazar la transición por un fade temporizado.

Ejecutar Accessibility Guideline API, Accessibility Scanner y Xcode Accessibility Inspector. Completar pruebas manuales con VoiceOver y TalkBack; los tests de widgets no sustituyen lectores reales.

## 9. Corregir RTL por geometría medida

Preferir centros reales obtenidos de cada `RenderBox` y guardarlos por índice lógico:

```dart
final centersByLogicalIndex = destinations.map((key) {
  final box = key.currentContext!.findRenderObject()! as RenderBox;
  return box.localToGlobal(box.size.center(Offset.zero), ancestor: dockBox).dx;
}).toList(growable: false);
```

Para una distribución uniforme, usar:

\[
x_i=
\begin{cases}
x_0+i\,s & \text{LTR}\\
W-x_0-i\,s & \text{RTL}
\end{cases}
\]

Leer `Directionality.of(context)`. Mantener `drag.dx` como coordenada física y resolver selección por centro medido más cercano. Si cambia dirección, tamaño u orientación durante una animación, retargetear desde posición y velocidad actuales.

Usar `EdgeInsetsDirectional`, `AlignmentDirectional`, `start/end` y espejado semántico de iconos cuando corresponda. Mantener índices, analítica y orden semántico en orden lógico. Probar árabe, hebreo, texto bidi mixto, cinco destinos, rotación y escalado de texto.

## Privacidad, observabilidad y rollout

No registrar texto del borrador, contenido subyacente, vectores crudos de sensores ni frases pronunciadas por accesibilidad.

Emitir eventos versionados y agregados:

- `dock_composer_dismissed_v1`: método `swipe|close|back|a11y`, bucket de progreso/velocidad.
- `dock_haptic_boundary_summary_v1`: cantidad por gesto y cero posiciones crudas.
- `glass_cache_summary_v1`: hit/miss, causa de invalidación y buckets de frame time.
- `dock_text_layout_summary_v1`: bucket de líneas/altura y locale, nunca el draft.
- `utility_deck_morph_completed_v1`: origen, resultado y cancelación.

Incluir kill switches técnicos para sensores, snapshot manual, tinte dinámico y morph. No convertirlos en “capas opcionales” del producto final: usarlos para rollout seguro y recuperación. Desplegar internal → beta → 1% → 5% → 20% → 50% → 100%, avanzando solo con gates verdes.

## Gates de producción

Bloquear entrega si falla cualquiera de estos criterios:

- `dart format`, `flutter analyze` y suite relevante sin errores, warnings ni infos.
- Frames dentro de presupuesto: ≥99.5% en gama media y ≥99% en gama baja, medidos en escenarios de 60 y 120 Hz.
- Presupuesto por frame: 16.67 ms a 60 Hz y 8.33 ms a 120 Hz; reportar p50/p95/p99 de UI y raster.
- Respuesta visual/háptica p95 ≤50 ms desde input.
- Exactamente un tick por transición de índice; cero duplicados u omisiones en pruebas deterministas.
- Éxito de swipe-down ≥98% y descarte accidental <0.5%, ambos `PANDLY-CALIBRATED` y medidos.
- Error de altura ≤1 píxel lógico y cero texto recortado en la matriz tipográfica.
- Error de centro RTL ≤0.5 píxeles lógicos y cero destinos incorrectos.
- Contraste ≥3:1 para límites funcionales y ≥4.5:1 para texto/iconos normales.
- Cobertura de semántica crítica 100%; éxito de tareas VoiceOver/TalkBack ≥98%.
- Cero frames con snapshot obsoleto; invalidación correcta en 100% de casos de prueba.
- Hit rate de caché pesada ≥95% cuando la escena sea elegible, sin exigir 0 ms total de GPU.
- Límite de memoria de snapshots verificado con DPR máximo; valor final marcado `PANDLY-CALIBRATED`.
- Sin regresión superior a 1 punto porcentual de batería en una corrida controlada de 30 minutos, antes/después, en el mismo dispositivo y escena; tratar este guardrail inicial como `PANDLY-CALIBRATED`.

Guardar evidencia por tier de hardware, SO, frecuencia, orientación, locale, text scale, renderer y modo de compilación.

## Antipatrones que deben bloquear la entrega

- Duración fija para swipe-back, morph del Deck o retarget de altura.
- `selectionClick()` en cada evento de puntero.
- `HitTestBehavior` presentado como solución de la arena de gestos.
- Conteo de `\n` o caracteres para altura.
- `Hero` o montaje condicional que rompe la identidad del Utility Deck.
- `RepaintBoundary` presentado como garantía de caché o 0 ms.
- `ImageCache` global usado para snapshots del Dock.
- Captura `toImage/toByteData` cada frame.
- Snapshot congelado mientras cambia el backdrop.
- Saturación 1.10–1.25 presentada como garantía de contraste.
- Sensor que altera hitboxes o registra vectores crudos.
- Strings de Semantics hardcodeados.
- Fórmula LTR con un signo invertido añadido al final.
- Háptica como único feedback.
- Aprobar rendimiento en `debug`.

## Definición de terminado

Considerar terminado únicamente cuando:

1. El composer se descarta por gesto, alternativas y accesibilidad sin conflicto con edición.
2. La lente entrega un tick preciso por centro cruzado.
3. Luz y tinte reaccionan con estabilidad, contraste y privacidad.
4. El vidrio pesado deja de rasterizarse cuando es seguro y nunca muestra un frame obsoleto.
5. El Dock crece por layout tipográfico real y conserva continuidad física.
6. El Utility Deck nace y vuelve al botón `+` como un solo objeto.
7. Semantics, foco, reduced motion, LTR y RTL pasan automatización y pruebas humanas.
8. Rendimiento, memoria, batería, telemetría y rollout tienen evidencia reproducible.

## Fuentes oficiales

- Apple, [Meet Liquid Glass — WWDC25](https://developer.apple.com/videos/play/wwdc2025/219/)
- Apple, [Core Motion](https://developer.apple.com/documentation/coremotion)
- Flutter, [HapticFeedback.selectionClick](https://api.flutter.dev/flutter/services/HapticFeedback/selectionClick.html)
- Flutter, [GestureDetector](https://api.flutter.dev/flutter/widgets/GestureDetector-class.html)
- Flutter, [RawGestureDetector](https://api.flutter.dev/flutter/widgets/RawGestureDetector-class.html)
- Flutter, [TextPainter](https://api.flutter.dev/flutter/painting/TextPainter-class.html)
- Flutter, [Semantics](https://api.flutter.dev/flutter/widgets/Semantics-class.html)
- Flutter, [Directionality](https://api.flutter.dev/flutter/widgets/Directionality-class.html)
- Flutter, [FocusManager](https://api.flutter.dev/flutter/widgets/FocusManager-class.html)
- Flutter, [MediaQuery.disableAnimationsOf](https://api.flutter.dev/flutter/widgets/MediaQuery/disableAnimationsOf.html)
- Flutter, [OverlayPortal](https://api.flutter.dev/flutter/widgets/OverlayPortal-class.html)
- Flutter, [CompositedTransformFollower](https://api.flutter.dev/flutter/widgets/CompositedTransformFollower-class.html)
- Flutter, [RepaintBoundary](https://api.flutter.dev/flutter/widgets/RepaintBoundary-class.html)
- Flutter, [RenderRepaintBoundary.toImage](https://api.flutter.dev/flutter/rendering/RenderRepaintBoundary/toImage.html)
- Flutter, [ImageCache](https://api.flutter.dev/flutter/painting/ImageCache-class.html)
- Flutter, [Performance best practices](https://docs.flutter.dev/perf/best-practices)
- Flutter, [DevTools Performance](https://docs.flutter.dev/tools/devtools/performance)
- Flutter, [Accessibility testing](https://docs.flutter.dev/ui/accessibility/accessibility-testing)
- W3C, [WCAG 2.2 Non-text Contrast](https://www.w3.org/WAI/WCAG22/Understanding/non-text-contrast.html)
- W3C, [WCAG 2.2 Contrast Minimum](https://www.w3.org/WAI/WCAG22/Understanding/contrast-minimum)

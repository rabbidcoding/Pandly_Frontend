---
name: apple-liquid-glass-navbar-physics
description: Auditar, diseñar, implementar y probar animaciones físicas Apple-style para navbars, bottom bars, docks, pills de selección y transiciones navbar↔composer Liquid Glass en Flutter/Pandly, especialmente con liquid_glass_easy. Usar cuando se pidan resortes reales, masa, inercia, amortiguamiento, arrastre con velocidad, rebote, continuidad al retargetear, deformación tipo gel, highlights reactivos a sensores, energización óptica al tocar o eliminación de Tween/duraciones fijas.
---

# Apple Liquid Glass Navbar Physics

## Objetivo

Construir movimiento Liquid Glass continuo y dirigido por estado físico, no por un reloj de duración fija. Mantener posición, velocidad e intención gestual durante taps, arrastres, interrupciones y morphs entre la navbar y el composer.

No afirmar que existe una constante secreta publicada por Apple para Liquid Glass. Apple publica el modelo masa–resorte–amortiguador, conversiones de parámetros y principios de interacción; no publica los valores internos exactos de cada control del sistema.

## Etiquetar la certeza

Usar estas etiquetas al justificar decisiones o parámetros:

- **APPLE-DOCUMENTED**: Apple lo explica o muestra directamente.
- **DERIVED**: se obtiene algebraicamente del modelo publicado.
- **PACKAGE-VERIFIED**: corresponde a la API o fuente de la versión instalada.
- **PANDLY-SPEC**: requisito obligatorio de producto no atribuido a Apple.
- **PANDLY-CALIBRATED**: valor inicial elegido para este producto y sujeto a pruebas.
- **HEURISTIC**: aproximación de interacción no publicada por Apple.

No mezclar las etiquetas. Nunca vender un preset de Pandly como “el número exacto de Apple”.

## Flujo obligatorio

1. Inspeccionar el proyecto antes de editar.
   - Leer las instrucciones locales y el `pubspec.yaml`.
   - Confirmar Flutter, plataforma, renderer y versión exacta de `liquid_glass_easy`.
   - Localizar la navbar, el indicador/pill, el dock, el composer y su estado compartido.
   - Identificar drivers de movimiento, deformación, luz y sensores.
2. Auditar los temporizadores geométricos.
   - Buscar `AnimatedContainer`, `AnimatedPositioned`, `TweenAnimationBuilder`, `animateTo`, `Curves.*`, `Timer`, `Future.delayed`, `animationDuration` y constantes en milisegundos.
   - Marcar como defecto cualquier duración que controle posición, tamaño, radio, escala, offset o deformación del cristal.
   - No eliminar una duración óptica sin comprobar su función; reemplazar la materialización del cristal con lensing/deformación cuando sea posible.
3. Elegir la ruta mínima correcta.
   - Usar la ruta física incorporada del paquete para navegación por tap si conserva el estado necesario.
   - Usar un `SpringSimulation` propio cuando el arrastre deba entregar la velocidad real al resorte, cuando varias propiedades deban compartir fase o cuando se necesite un morph navbar↔composer interrumpible.
   - No apilar un segundo tween sobre una simulación física.
4. Implementar una única fuente de verdad.
   - Modelar un objeto de cristal persistente y un target discreto.
   - Conservar posición y velocidad al cambiar el target.
   - Derivar la geometría renderizada del estado físico; no mantener animaciones independientes que puedan desfasarse.
   - Integrar obligatoriamente energía óptica de touch y orientación inercial en móviles compatibles.
5. Validar física, interacción, accesibilidad y rendimiento.
6. Entregar el código, parámetros etiquetados, evidencia de pruebas y riesgos pendientes.

## Modelo físico exacto

Modelar cada grado de libertad geométrico \(x\) con:

\[
m\ddot{x}+c\dot{x}+k(x-x_t)=0
\]

\[
F_s=-k(x-x_t),\qquad F_d=-c\dot{x},\qquad
\ddot{x}=\frac{-k(x-x_t)-c\dot{x}}{m}
\]

Donde:

- \(m\): masa perceptual del elemento.
- \(k\): rigidez; aumenta la aceleración hacia el target.
- \(c\): amortiguamiento; disipa energía según la velocidad.
- \(x_t\): target actual, modificable en cualquier frame.

Derivar:

\[
\omega_n=\sqrt{\frac{k}{m}},\qquad
\zeta=\frac{c}{2\sqrt{mk}},\qquad
R=\frac{2\pi}{\omega_n}=2\pi\sqrt{\frac{m}{k}}
\]

- \(\zeta<1\): subamortiguado, con overshoot.
- \(\zeta=1\): críticamente amortiguado, retorno más rápido sin overshoot.
- \(\zeta>1\): sobreamortiguado, sin overshoot y más pesado.

Dejar que `SpringSimulation` resuelva los casos subamortiguado, crítico y sobreamortiguado. No implementar una aproximación por frames ni una curva Bézier.

### Conversión Apple duration/bounce

Apple documenta una interfaz perceptual común de `duration` y `bounce`; Flutter expone una conversión que declara equivalencia con `SwiftUI.spring(duration:bounce:blendDuration:)`.

Para \(m=1\):

\[
k=\frac{4\pi^2}{T^2}
\]

\[
\zeta=
\begin{cases}
1-b,& b>0\\
\frac{1}{1+b},& -1<b\le 0
\end{cases}
\]

\[
c=2\zeta\sqrt{mk}
\]

Tratar \(T\) como período/respuesta perceptual usado para obtener \(k\), nunca como deadline. La simulación no termina al llegar a \(T\); termina al satisfacer tolerancias de distancia y velocidad.

Cuando el requerimiento diga “sin duración”, exponer `mass`, `stiffness` y `damping`, o `response` y `dampingRatio`. No usar `Future.delayed(T)` ni cortar la animación en \(T\).

## Reglas Apple para movimiento fluido

Aplicar todas:

- Responder al touch en el mismo frame o el siguiente.
- Seguir el dedo 1:1 durante el drag; usar filtrado sólo para ruido medido.
- Mantener comportamientos dinámicos activos y redirigibles.
- Transferir la velocidad del gesto al resorte.
- Al retargetear, iniciar desde la posición y velocidad actuales; no reiniciar desde reposo.
- Proyectar el momentum para elegir destino; no decidir sólo por la posición más cercana.
- Usar rebote visible cuando exista momentum direccional. En un simple tap, preferir amortiguamiento crítico o un overshoot muy sutil.
- Aplicar histéresis al abandonar una selección para evitar flicker.
- Deformar y refractar el material como una unidad; no hacer desaparecer una pastilla y aparecer otra sin continuidad.
- Inyectar energía óptica al touch-down y hacerla decaer mediante física, nunca con un fade temporizado.
- Hacer que highlight, lensing y refracción respondan continuamente a la orientación física del dispositivo.
- Al crecer el cristal, reforzar gradualmente profundidad, sombra, lensing y scattering en vez de limitarse a escalar píxeles.
- Con Reduce Motion, reducir o eliminar la elasticidad y conservar orientación y feedback inmediato.

## Elegir la implementación

| Caso | Ruta | Motivo |
|---|---|---|
| Tap entre íconos y pill física soportada | `LiquidGlassPillMode.both` | Usa el pipeline físico/refractante del paquete |
| Sólo Impeller está garantizado | `LiquidGlassPillMode.impellerOnly` | Evita una ruta no soportada |
| Drag con velocidad real al soltar | `AnimationController.unbounded` + `SpringSimulation` | Permite entregar \(v_0\) en px/s |
| Morph navbar↔composer | Estado físico propio compartido | Coordina centro, ancho, alto y deformación |
| Reduce Motion | Resorte crítico/sobreamortiguado o snap seguro | Elimina elasticidad sin romper la navegación |

En `liquid_glass_easy 3.3.1`, no confundir:

- `animated: true` + `animationDuration` + `animationCurve`: ruta temporizada para el highlight.
- `mode: LiquidGlassPillMode.both` o `impellerOnly`: ruta de pill de cristal con spring físico.

Auditar nuevamente al cambiar de versión. En la fuente observada de `3.3.1`, la ruta interna de drag asigna velocidad de viaje cero al soltar antes del snap. No usarla como prueba de “velocity handoff” real: implementar la ruta personalizada o corregir la dependencia con una prueba que demuestre \(v_0\ne0\).

## Configurar la ruta física del paquete

Usar como punto de partida, no como constante de Apple:

```dart
const appleLikePill = LiquidGlassNavPillStyle(
  mode: LiquidGlassPillMode.both,
  animated: false, // Evita el tier duration + curve.
  travelStiffness: 320.0,
  travelDamping: 29.0,
  jelly: LiquidGlassJellyConfig(
    style: LiquidGlassJellyStyle.squashStretch,
    stiffness: 260.0,
    damping: 24.5,
    maxVelocity: 6.0,
    velocityClamp: 60.0,
    stretchWidth: 12.0,
    squashHeight: 6.0,
    anchorBias: -0.75,
    recoilScale: 1.35,
    recoilAnchor: 0.75,
    directionTau: 0.14,
  ),
);
```

Interpretar este preset:

- Viaje: \(m=1,\ k=320,\ c=29\), por lo que \(\zeta\approx0.81\).
- Jelly: \(m=1,\ k=260,\ c=24.5\), por lo que \(\zeta\approx0.76\).
- La deformación debe ser pequeña y comunicar energía, no convertir la navbar en gelatina.
- Si el widget no refracta con sus dimensiones deformadas, no simular jelly con un simple `Transform.scale`.

Comprobar la firma real de la versión instalada antes de copiar el snippet.

## Implementar velocity handoff real

Usar unidades coherentes: posición en logical px, velocidad en logical px/s y targets en el mismo espacio.

```dart
final class NavPillPhysics {
  NavPillPhysics(TickerProvider vsync, double initialX)
      : x = AnimationController.unbounded(
          vsync: vsync, value: initialX,
          animationBehavior: AnimationBehavior.preserve);

  final AnimationController x;
  static final travelSpring = SpringDescription.withDampingRatio(
    mass: 1.0, stiffness: 320.0, ratio: 0.81);

  void retarget(double target, {double? releaseVelocity}) {
    final v0 = releaseVelocity ?? x.velocity;
    x.animateWith(SpringSimulation(
      travelSpring, x.value, target, v0,
      tolerance: const Tolerance(distance: 0.25, velocity: 2.0)));
  }

  void beginDirectManipulation() => x.stop(canceled: false);
  void trackFinger(double localX) => x.value = localX;
  void dispose() => x.dispose();
}
```

Al arrastrar:

1. Convertir el dedo al centro de la pill y asignar directamente `x.value`.
2. Medir `DragEndDetails.velocity.pixelsPerSecond.dx` y proyectar el índice.
3. Llamar `retarget(targetCenter, releaseVelocity: velocityX)`.

Para proyección física, preferir la física balística de la plataforma o:

```dart
double projectedRestX(double x, double v) =>
    FrictionSimulation(0.135, x, v).finalX; // PANDLY-CALIBRATED
```

Elegir el target más cercano a `projectedRestX`, aplicar límites e histéresis y después ejecutar el spring. Calibrar el drag con trazas de gestos reales.

En un nuevo tap durante el movimiento:

```dart
final carriedVelocity = physics.x.velocity;
physics.retarget(newTarget, releaseVelocity: carriedVelocity);
```

No establecer la velocidad a cero, no saltar la posición al centro anterior y no crear un controller nuevo.

## Morph navbar ↔ composer

Mantener una sola identidad de cristal durante el cambio:

1. Conservar el mismo nodo/lens siempre que la arquitectura lo permita.
2. Simular centro, ancho y alto con resortes compatibles.
3. Derivar el radio de la geometría actual; evitar animarlo con un tween independiente.
4. Derivar lensing, scattering, sombra y brillo del progreso físico o del tamaño actual.
5. Montar el contenido del composer antes de necesitarlo y recortarlo con la geometría del cristal.
6. Mantener foco, teclado y semántica fuera del driver visual; no esperar 220 ms para pedir focus.
7. Al cerrar durante la expansión, retargetear desde cada valor y velocidad actuales.

Usar un vector de estado cuando varias propiedades deban compartir energía:

\[
\mathbf{M}\ddot{\mathbf{x}}+
\mathbf{C}\dot{\mathbf{x}}+
\mathbf{K}(\mathbf{x}-\mathbf{x}_t)=0
\]

En Flutter puede ser más simple usar un controller por eje con el mismo reloj y especificaciones relacionadas. No normalizar una velocidad en px/s como si fuera progreso/s sin convertirla:

\[
v_{\mathrm{progress}}=\frac{v_{\mathrm{px}}}{x_{\max}-x_{\min}}
\]

## Respuesta óptica inercial obligatoria

Implementar esta sección como **PANDLY-SPEC** en iOS y Android compatibles. Apple documenta lensing, flexión y energización con luz, pero no publica que Liquid Glass use CoreMotion en todos sus controles; no etiquetar esa atribución como **APPLE-DOCUMENTED**.

### Orientación del dispositivo

1. Crear `DeviceOpticalMotionSource` con Core Motion en iOS y el equivalente sensorial en Android.
2. Usar timestamps monotónicos y transformar attitude/gravity al espacio local de pantalla.
3. Calibrar al iniciar, volver del background o rotar; escuchar sólo con cristal visible y app en foreground.

Normalizar e imponer límites:

\[
\mathbf{u}=\operatorname{clamp}
\left(\mathbf{P}\mathbf{R}^{-1}\frac{\mathbf{g}}{g_0},-1,1\right)
\]

Filtrar el ruido como sistema continuo de primer orden:

\[
\tau\dot{\boldsymbol{\ell}}=\mathbf{u}-\boldsymbol{\ell},
\qquad
\alpha=1-e^{-\Delta t/\tau},
\qquad
\boldsymbol{\ell}\leftarrow
\boldsymbol{\ell}+\alpha(\mathbf{u}-\boldsymbol{\ell})
\]

\(\tau\) es una constante física del filtro, no una duración de animación. Calibrarla con trazas reales y usar `dt` del timestamp del sensor.

Aplicar la salida únicamente al shader:

\[
\mathbf{h}=\mathbf{h}_0+
A\boldsymbol{\ell}+
B\,\operatorname{clamp}\left(\frac{\mathbf{v}}{v_{\mathrm{ref}}},-1,1\right)
\]

Usar \(\mathbf{h}\) para desplazar el highlight especular y modular lensing, rim light y refracción. No modificar posición, tamaño, target, hitbox ni selección de la navbar con sensores. En hardware sin sensor compatible, alimentar el mismo pipeline con \(\boldsymbol{\ell}=\mathbf{0}\); no eliminar la arquitectura.

### Energía óptica del touch

Modelar una energía escalar \(E\) con:

\[
m_E\ddot{E}+c_E\dot{E}+k_E(E-E_0)
=J_{\mathrm{touch}}\delta(t-t_{\downarrow})
\]

- Inyectar un impulso acotado en touch-down.
- En release/cancel, retargetear \(E\) a reposo conservando su velocidad.
- Usar \(E\) para flex, highlight gain, lensing, rim brightness y scattering.
- Combinar \(E\), orientación filtrada y velocidad gestual en un único estado óptico.
- Partir de \(m_E=1,\ k_E=500,\ c_E=44.7\) (**PANDLY-CALIBRATED**, crítico).
- Prohibir `OpacityTween`, `easeOutBack`, delay o cronómetro para simular esta energía.

Evitar doble respuesta: si el paquete ya modifica una propiedad óptica, componer en un solo shader/uniform o desactivar una de las contribuciones. No sumar dos highlights independientes.

## Masa, densidad y tensión superficial

No inventar que Flutter simula vidrio molecular. Mapear propiedades perceptuales a grados de libertad controlables.

### Masa/densidad perceptual

Para un cristal que aumenta de área:

\[
m(A)=m_0\left(\frac{A}{A_0}\right)^\alpha
\]

Usar inicialmente \(\alpha\in[0.35,0.50]\) como **HEURISTIC**. Luego elegir \(\omega_n\) y \(\zeta\), y recalcular:

\[
k=m\omega_n^2,\qquad c=2\zeta m\omega_n
\]

No aumentar sólo \(m\): cambiaría la respuesta por accidente. Para que el composer se sienta más pesado, reducir deliberadamente \(\omega_n\) y mantener \(\zeta\) cerca de crítico.

### Tensión superficial visual

Modelar la deformación \(q\) como otro resorte que vuelve a \(q=0\):

\[
m_q\ddot{q}+c_q\dot{q}+k_qq=I(v)
\]

Usar un impulso acotado derivado de la velocidad, por ejemplo:

\[
I(v)=s\tanh\left(\frac{v}{v_{\mathrm{ref}}}\right)
\]

Conservar aproximadamente el área:

\[
w=w_0(1+q),\qquad h=\frac{h_0}{1+q}
\]

Limitar \(q\) para evitar radios negativos, clipping y distorsión óptica excesiva. Preferir `LiquidGlassJelly` cuando redimensione realmente el lens y vuelva a refractar el contenido.

## Presets iniciales para Pandly

Todos son **PANDLY-CALIBRATED** y deben validarse en dispositivo:

| Movimiento | \(m\) | \(k\) | \(c\) | \(\zeta\) aprox. | Intención |
|---|---:|---:|---:|---:|---|
| Pill entre íconos | 1.00 | 320 | 29.0 | 0.81 | Elástico, contenido |
| Navbar→composer | 1.25 | 260 | 33.0 | 0.92 | Más masa, casi crítico |
| Feedback de press | 1.00 | 500 | 44.7 | 1.00 | Inmediato, sin rebote |
| Deformación jelly | 1.00 | 260 | 24.5 | 0.76 | Energía visual pequeña |

Ajustar en este orden:

1. Elegir la rapidez con \(k/m\) o \(\omega_n\).
2. Elegir overshoot con \(\zeta\).
3. Ajustar magnitud de deformación por separado.
4. Validar con taps, flicks y reversas reales.

No aumentar `recoilScale` para arreglar un viaje lento; son fenómenos distintos.

## Accesibilidad

Consultar `MediaQuery.disableAnimationsOf(context)`.

Cuando esté activo:

- Desactivar jelly, recoil y overshoot.
- Fijar la contribución sensorial a neutral y reducir el impulso óptico sin ocultar la selección.
- Usar \(\zeta\ge1\) con desplazamiento corto, o hacer snap si la plataforma lo requiere.
- Reducir lensing, flashes y cambios de profundidad.
- Mantener feedback táctil inmediato, foco y semántica.
- No ocultar el cambio de selección.

No confiar sólo en `AnimationBehavior`; controlar explícitamente la especificación y los efectos de material.

## Estabilidad numérica y rendimiento

- Integrar con `dt` real y comportamiento independiente de 60/90/120 Hz.
- Si se implementa un solver propio, subdividir pasos grandes; usar como referencia un máximo de \(1/240\) s por subpaso.
- Limitar el delta después de reanudar la app para evitar explosiones numéricas.
- Detener el ticker sólo cuando se cumplan distancia y velocidad.
- Evitar allocations, layouts globales y recompilación de shaders en cada tick.
- Desacoplar frecuencia sensorial y frecuencia de render; conservar sólo la muestra filtrada más reciente.
- Reducir la tasa de muestreo en ahorro de energía sin cambiar la física ni producir saltos.
- Mantener el área de blur/refracción acotada.
- Probar Impeller y Skia si se usa `LiquidGlassPillMode.both`.
- No usar tolerancias tan estrictas que el controller quede activo indefinidamente.

## Pruebas obligatorias

### Física

- Comparar la misma trayectoria a 60 y 120 Hz; el reposo y overshoot deben coincidir dentro de tolerancia.
- Retargetear a mitad de trayecto y comprobar cero salto de posición.
- Verificar continuidad de velocidad al retargetear.
- Soltar drag en ambos sentidos y demostrar \(v_0\ne0\).
- Probar reversa rápida, velocity extrema, target igual al actual y app resume.
- Fallar ante `NaN`, infinito, radio negativo o geometría fuera de límites.

### Widget e integración

- Tap secuencial, tap rápido alternado y tap durante un drag.
- Drag lento, flick, cancelación del gesto y multi-touch accidental.
- Abrir/cerrar composer durante el morph.
- Aparición del teclado, cambio de orientación e inset inferior.
- Probar orientación neutra, inclinación sostenida, shake, ruido, rotación y background/foreground.
- Verificar que sensores nunca cambien geometría, target, hitbox ni semántica.
- Reduce Motion, lector de pantalla y navegación por teclado.
- Resting states con golden tests; trayectorias con tests numéricos, no sólo screenshots.

### Gates de producción

- Cero duración fija para geometría o deformación.
- Error final de posición \(\le0.25\) logical px.
- Velocidad final \(\le2\) logical px/s.
- Sin salto de posición al retargetear.
- Error de continuidad de velocidad \(\le5\) logical px/s o \(\le2\%\), el mayor.
- Feedback visual dentro del mismo frame o el siguiente.
- Highlight inercial estable en reposo, sin jitter visible.
- Cero salto óptico al rotar, reanudar o cambiar la frecuencia del sensor.
- Ticker inactivo después del settle.
- Sin frame misses atribuibles a compilación de shader durante el flujo crítico.
- Presets documentados con su etiqueta de certeza.

## Antipatrones que deben bloquear la entrega

```dart
AnimatedPositioned(duration: const Duration(milliseconds: 220), ...)
AnimatedContainer(duration: const Duration(milliseconds: 220), ...)
TweenAnimationBuilder(duration: const Duration(milliseconds: 220), ...)
controller.animateTo(target, duration: ..., curve: ...)
Future.delayed(const Duration(milliseconds: 220), ...)
```

Bloquear también:

- Poner `v0 = 0` al soltar o retargetear.
- Animar el indicador y el cristal con clocks distintos.
- Usar `Transform.scale` como sustituto de refracción/deformación real.
- Conectar acelerómetro crudo directamente al shader.
- Permitir que el giroscopio desplace la pill o cambie la selección.
- Elegir destino sólo con `round(position)` tras un flick.
- Hacer bounce fuerte en cada tap sin momentum.
- Ocultar problemas con una curva `easeOutBack`.
- Declarar “Apple exacto” sin fuente y etiqueta.

## Definición de terminado

Entregar:

1. Auditoría de la implementación anterior.
2. Ecuaciones y parámetros finales con etiquetas.
3. Código físico implementado.
4. Evidencia de velocity handoff y retarget continuo.
5. Pruebas y métricas en dispositivos de al menos 60 y 120 Hz cuando estén disponibles.
6. Evidencia de respuesta inercial y touch energy sin alterar geometría.
7. Comportamiento de Reduce Motion.
8. Lista explícita de cualquier duración óptica restante y por qué no controla geometría.

## Fuentes oficiales y primarias

- Apple, WWDC23, “Animate with springs”: https://developer.apple.com/videos/play/wwdc2023/10158/
- Apple, WWDC18, “Designing Fluid Interfaces”: https://developer.apple.com/videos/play/wwdc2018/803/
- Apple, WWDC25, “Meet Liquid Glass”: https://developer.apple.com/videos/play/wwdc2025/219/
- Apple Core Motion: https://developer.apple.com/documentation/coremotion
- Apple Human Interface Guidelines, Motion: https://developer.apple.com/design/human-interface-guidelines/motion
- Apple Human Interface Guidelines, Materials: https://developer.apple.com/design/human-interface-guidelines/materials
- Flutter, `SpringDescription.withDurationAndBounce`: https://api.flutter.dev/flutter/physics/SpringDescription/SpringDescription.withDurationAndBounce.html
- Flutter, `SpringSimulation`: https://api.flutter.dev/flutter/physics/SpringSimulation-class.html
- Flutter, `AnimationController.animateWith`: https://api.flutter.dev/flutter/animation/AnimationController/animateWith.html
- Flutter, physics simulation cookbook: https://docs.flutter.dev/cookbook/animation/physics-simulation
- Flutter, platform channels: https://docs.flutter.dev/platform-integration/platform-channels
- `liquid_glass_easy 3.3.1` y repositorio: https://pub.dev/packages/liquid_glass_easy · https://github.com/AhmeedGamil/liquid_glass_easy
- APIs `LiquidGlassNavPillStyle` y `LiquidGlassJellyConfig`: https://pub.dev/documentation/liquid_glass_easy/latest/liquid_glass_easy/LiquidGlassNavPillStyle-class.html · https://pub.dev/documentation/liquid_glass_easy/latest/liquid_glass_easy/LiquidGlassJellyConfig-class.html

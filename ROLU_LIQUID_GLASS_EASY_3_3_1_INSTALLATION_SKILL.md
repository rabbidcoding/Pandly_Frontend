---
name: rolu-liquid-glass-easy-installation
title: "Rolu — liquid_glass_easy 3.3.1 Installation & Adoption Skill"
short_name: "RLGE"
version: "1.0.0"
status: "Production Candidate"
language: "es-419"
artifact_type: "AI coding-assistant skill"
package:
  name: "liquid_glass_easy"
  required_version: "^3.3.1"
  locked_major: 3
  sdk: "Flutter"
  license: "MIT"
platforms:
  - "Android"
  - "iOS"
  - "Linux"
  - "macOS"
  - "Web"
  - "Windows"
product:
  name: "Rolu"
  category:
    - "Social"
    - "Roleplay"
    - "Premium Gen Z App"
design_system_dependencies:
  - "Red Panda Premium Color System"
  - "Rolu Superellipse Geometry System"
  - "Rolu Adaptive Superellipse Dock"
  - "Rolu Liquid Utility Deck"
rendering_targets:
  preferred: "Impeller"
  fallback:
    - "Skia with LiquidGlassView"
    - "Frosted fallback"
owners:
  - "Flutter Engineering"
  - "Design Systems"
  - "Performance Engineering"
  - "Quality Engineering"
  - "Accessibility"
---

# ROLU — LIQUID GLASS EASY 3.3.1

## Skill de instalación, configuración, adopción y validación para Flutter

> **Propósito:** instalar y adoptar `liquid_glass_easy: ^3.3.1` de forma reproducible, segura, medible y coherente con el sistema visual de Rolu.

Esta skill no se limita a añadir una dependencia. Define:

- cómo instalarla;
- cómo verificar la instalación;
- cómo decidir entre Impeller y Skia;
- cómo configurar el pipeline de fondo;
- cómo utilizar `LiquidGlassLens`;
- cómo integrar squircles y superellipses;
- cómo usar `LiquidGlassBlender`;
- cómo seleccionar `OpticalBorder` o `ClassicBorder`;
- cómo construir fallbacks;
- cómo evitar regresiones;
- cómo medir rendimiento;
- cómo integrar la dependencia en CI;
- cómo auditar código generado por una IA;
- cómo revertir o degradar la experiencia sin romper la app.

---

# 0. Contrato de la skill

## 0.1 Resultado obligatorio

Después de aplicar esta skill, el proyecto debe:

1. declarar `liquid_glass_easy: ^3.3.1`;
2. resolver correctamente dependencias;
3. compilar en las plataformas objetivo;
4. importar el paquete sin errores;
5. renderizar al menos una lente funcional;
6. usar Impeller como ruta preferida cuando esté disponible;
7. proporcionar `LiquidGlassView` en rutas Skia que requieran refracción;
8. degradar a frosted glass cuando no exista captura válida;
9. utilizar superellipse/squircle para la geometría Rolu;
10. no introducir formas o colores fuera de los design systems;
11. contar con pruebas y benchmarks;
12. incluir un mecanismo de rollback;
13. evitar lentes costosas dentro de scrollables;
14. no bloquear interacción, accesibilidad o legibilidad.

---

## 0.2 Alcance

Incluye:

- instalación;
- `pubspec.yaml`;
- importación;
- configuración inicial;
- arquitectura de wrappers;
- Impeller;
- Skia;
- `LiquidGlassView`;
- `LiquidGlassLens`;
- `LiquidGlassStyle`;
- `LiquidGlassShape`;
- `LiquidGlassAppearance`;
- `LiquidGlassRefraction`;
- `LiquidGlassBlender`;
- componentes prefabricados;
- clipping;
- borders;
- scroll;
- performance;
- testing;
- CI;
- troubleshooting;
- rollback;
- seguridad de actualización.

---

## 0.3 Fuera de alcance

No define por completo:

- el diseño visual de cada pantalla;
- shaders propios;
- implementación interna del paquete;
- animaciones Rive;
- catálogo de componentes Rolu;
- navegación completa;
- backend;
- lógica de producto.

---

# 1. Versión normativa

## 1.1 Dependencia oficial

```yaml
dependencies:
  liquid_glass_easy: ^3.3.1
```

---

## 1.2 Comando oficial

```bash
flutter pub add liquid_glass_easy
```

El comando agrega una versión compatible con la última resolución disponible.

Para garantizar que el proyecto declare explícitamente la versión elegida por Rolu, verificar después:

```yaml
liquid_glass_easy: ^3.3.1
```

---

## 1.3 Política de versión

Esta skill está escrita para:

```text
liquid_glass_easy 3.3.1
```

Se permite:

```text
>= 3.3.1 < 4.0.0
```

mediante caret syntax:

```yaml
^3.3.1
```

Sin embargo, producción debe:

- conservar `pubspec.lock`;
- revisar cambios resueltos;
- ejecutar pruebas antes de actualizar;
- no aceptar una versión mayor automáticamente;
- no editar `pubspec.lock` a mano;
- no usar `any`.

---

## 1.4 Diferencia entre manifiesto y lockfile

`pubspec.yaml` expresa intención:

```yaml
liquid_glass_easy: ^3.3.1
```

`pubspec.lock` expresa resolución reproducible:

```text
versión exacta instalada
```

En apps Flutter:

- versionar `pubspec.lock`;
- revisar diffs;
- usar la misma versión en desarrollo, CI y release.

---

# 2. Prerrequisitos

## 2.1 Flutter

Verificar:

```bash
flutter --version
```

El proyecto debe utilizar una versión estable y compatible con las APIs requeridas por el paquete.

---

## 2.2 Diagnóstico

Ejecutar:

```bash
flutter doctor -v
```

No continuar a producción con errores críticos en:

- Flutter SDK;
- Android toolchain;
- Xcode;
- navegador;
- desktop toolchain;
- dispositivos objetivo.

---

## 2.3 Estado del proyecto

Antes de instalar:

```bash
git status
```

Recomendado:

```bash
git switch -c feat/liquid-glass-easy-3-3-1
```

Crear un punto de reversión:

```bash
git add .
git commit -m "chore: checkpoint before liquid_glass_easy 3.3.1"
```

---

## 2.4 Espacio y caché

Comprobar:

```bash
flutter pub cache repair
```

solo si existe corrupción.

No ejecutar limpieza agresiva de caché como paso rutinario.

---

# 3. Instalación

## 3.1 Método preferido

```bash
flutter pub add liquid_glass_easy
```

Después, revisar:

```bash
grep -n "liquid_glass_easy" pubspec.yaml
```

Resultado esperado:

```yaml
dependencies:
  liquid_glass_easy: ^3.3.1
```

---

## 3.2 Método manual

Editar:

```yaml
dependencies:
  flutter:
    sdk: flutter

  liquid_glass_easy: ^3.3.1
```

Después:

```bash
flutter pub get
```

---

## 3.3 Importación

```dart
import 'package:liquid_glass_easy/liquid_glass_easy.dart';
```

---

## 3.4 Verificación de resolución

```bash
flutter pub deps | grep liquid_glass_easy
```

También:

```bash
flutter pub outdated
```

La presencia de una versión más reciente no autoriza una actualización automática.

---

# 4. Validación mínima

Crear temporalmente:

```dart
import 'package:flutter/material.dart';
import 'package:liquid_glass_easy/liquid_glass_easy.dart';

class LiquidGlassSmokeTest extends StatelessWidget {
  const LiquidGlassSmokeTest({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          const DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Color(0xFF17191D),
                  Color(0xFF1E2127),
                  Color(0xFFE6533C),
                ],
              ),
            ),
          ),
          Center(
            child: SizedBox(
              width: 260,
              height: 150,
              child: LiquidGlassLens(
                style: const LiquidGlassStyle(
                  shape: LiquidGlassShape.squircle(
                    cornerRadius: 28,
                    clipQuality: LiquidGlassClipQuality.exact,
                  ),
                  appearance: LiquidGlassAppearance(
                    color: Color(0x1AFFFFFF),
                  ),
                  refraction: LiquidGlassRefraction(
                    distortion: 0.10,
                    distortionWidth: 30,
                    magnification: 1.0,
                    chromaticAberration: 0.003,
                  ),
                ),
                child: const Center(
                  child: Text(
                    'Rolu Liquid Glass',
                    style: TextStyle(
                      color: Color(0xFFF5F7FA),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
```

---

## 4.1 Criterios de smoke test

Debe comprobarse:

- la app compila;
- el import resuelve;
- la lente aparece;
- el child queda recortado;
- la forma es squircle;
- no hay pantalla negra;
- no hay excepciones;
- el contenido detrás se percibe;
- el texto permanece legible;
- la interacción principal no se bloquea.

---

# 5. Modelo mental del paquete

## 5.1 LiquidGlassLens

`LiquidGlassLens` es layout-driven.

No se posiciona mediante API propietaria.

Su tamaño proviene de:

- constraints;
- `SizedBox`;
- `Row`;
- `Column`;
- `Stack`;
- child;
- layout Flutter.

```dart
SizedBox(
  width: 220,
  height: 120,
  child: LiquidGlassLens(
    child: const Center(
      child: Text('glass'),
    ),
  ),
)
```

---

## 5.2 Ruta Impeller

En Impeller:

- la lente puede leer el live backdrop;
- no requiere obligatoriamente `LiquidGlassView`;
- puede colocarse sobre la UI;
- la refracción se resuelve mediante la ruta adecuada.

---

## 5.3 Ruta Skia

En Skia:

- la refracción necesita un fondo capturado;
- usar `LiquidGlassView`;
- proporcionar `backgroundWidget`;
- colocar las lentes dentro de `child`.

Sin `LiquidGlassView`:

- la refracción completa no es posible;
- el paquete degrada a frosted glass;
- aparece un aviso de debug una vez.

---

## 5.4 Regla Rolu

```text
Impeller → lente directa cuando sea apropiado
Skia → LiquidGlassView como proveedor
Sin captura → frosted fallback
```

---

# 6. Arquitectura recomendada para Rolu

## 6.1 No dispersar configuración

No crear estilos distintos en cada pantalla.

Crear:

```text
lib/
└── design_system/
    └── liquid_glass/
        ├── rolu_liquid_glass.dart
        ├── rolu_glass_tokens.dart
        ├── rolu_glass_styles.dart
        ├── rolu_glass_lens.dart
        ├── rolu_glass_surface.dart
        ├── rolu_glass_quality.dart
        ├── rolu_glass_environment.dart
        ├── rolu_glass_diagnostics.dart
        └── rolu_glass_policy.dart
```

---

## 6.2 Export barrel

```dart
library rolu_liquid_glass;

export 'rolu_glass_environment.dart';
export 'rolu_glass_lens.dart';
export 'rolu_glass_policy.dart';
export 'rolu_glass_quality.dart';
export 'rolu_glass_styles.dart';
export 'rolu_glass_surface.dart';
export 'rolu_glass_tokens.dart';
```

---

# 7. Tokens

## 7.1 Refraction

```dart
abstract final class RoluGlassRefractionTokens {
  RoluGlassRefractionTokens._();

  static const double distortionSubtle = 0.06;
  static const double distortionStandard = 0.10;
  static const double distortionExpressive = 0.14;

  static const double distortionWidthCompact = 22;
  static const double distortionWidthStandard = 30;
  static const double distortionWidthLarge = 36;

  static const double magnificationNeutral = 1.0;
  static const double magnificationInteractive = 1.03;

  static const double chromaticAberrationSubtle = 0.0015;
  static const double chromaticAberrationStandard = 0.003;
}
```

---

## 7.2 Appearance

```dart
abstract final class RoluGlassAppearanceTokens {
  RoluGlassAppearanceTokens._();

  static const Color neutralTint = Color(0x1AFFFFFF);
  static const Color elevatedTint = Color(0x24FFFFFF);
  static const Color identityTint = Color(0x22E6533C);
  static const Color activeTint = Color(0x22FF6A4D);

  static const double saturationNeutral = 1.0;
  static const double saturationPremium = 1.12;
}
```

---

## 7.3 Squircle radii

```dart
abstract final class RoluGlassRadii {
  RoluGlassRadii._();

  static const double compact = 16;
  static const double standard = 20;
  static const double card = 24;
  static const double elevated = 28;
  static const double dock = 27;
  static const double panel = 32;
  static const double hero = 40;
}
```

---

# 8. Estilos centralizados

```dart
abstract final class RoluLiquidGlassStyles {
  RoluLiquidGlassStyles._();

  static const LiquidGlassStyle standardCard = LiquidGlassStyle(
    shape: LiquidGlassShape.squircle(
      cornerRadius: RoluGlassRadii.card,
      clipQuality: LiquidGlassClipQuality.exact,
      borderType: OpticalBorder(
        borderSaturation: 1.15,
        ambientIntensity: 1.0,
        borderSolidity: 0.0,
      ),
    ),
    appearance: LiquidGlassAppearance(
      color: RoluGlassAppearanceTokens.neutralTint,
      saturation: RoluGlassAppearanceTokens.saturationPremium,
    ),
    refraction: LiquidGlassRefraction(
      distortion: RoluGlassRefractionTokens.distortionStandard,
      distortionWidth:
          RoluGlassRefractionTokens.distortionWidthStandard,
      magnification:
          RoluGlassRefractionTokens.magnificationNeutral,
      chromaticAberration:
          RoluGlassRefractionTokens.chromaticAberrationSubtle,
    ),
  );

  static const LiquidGlassStyle interactiveButton = LiquidGlassStyle(
    shape: LiquidGlassShape.squircle(
      cornerRadius: RoluGlassRadii.standard,
      clipQuality: LiquidGlassClipQuality.exact,
      borderType: OpticalBorder(
        borderSaturation: 1.2,
        ambientIntensity: 1.1,
        borderSolidity: 0.0,
      ),
    ),
    appearance: LiquidGlassAppearance(
      color: RoluGlassAppearanceTokens.neutralTint,
    ),
    refraction: LiquidGlassRefraction(
      distortion: RoluGlassRefractionTokens.distortionSubtle,
      distortionWidth:
          RoluGlassRefractionTokens.distortionWidthCompact,
    ),
  );

  static const LiquidGlassStyle adaptiveDock = LiquidGlassStyle(
    shape: LiquidGlassShape.squircle(
      cornerRadius: RoluGlassRadii.dock,
      clipQuality: LiquidGlassClipQuality.exact,
      borderType: OpticalBorder(
        borderSaturation: 1.1,
        ambientIntensity: 1.2,
        borderSolidity: 0.0,
      ),
    ),
    appearance: LiquidGlassAppearance(
      color: Color(0xCC252A32),
      saturation: 1.06,
    ),
    refraction: LiquidGlassRefraction(
      distortion: 0.08,
      distortionWidth: 28,
      chromaticAberration: 0.002,
    ),
  );
}
```

---

# 9. Regla geométrica Rolu

## 9.1 Forma obligatoria

Para superficies rectangulares o cuadradas:

```dart
LiquidGlassShape.squircle(
  cornerRadius: ...,
  clipQuality: LiquidGlassClipQuality.exact,
)
```

---

## 9.2 `continuousRoundedRectangle`

Puede utilizarse cuando:

- el componente debe aproximarse a una cápsula continua;
- la forma crece horizontalmente;
- se busca una esquina continua menos distintiva;
- el clipping exacto no aporta valor visible;
- el perfil corresponde a una barra.

Sin embargo, el design system Rolu prioriza `squircle`.

---

## 9.3 Prohibido como default

```dart
LiquidGlassShape.roundedRectangle(...)
```

Solo usarlo:

- en fallback de muy bajo costo;
- en prototipo;
- con excepción documentada.

---

## 9.4 Clip quality

Para squircle:

```dart
clipQuality: LiquidGlassClipQuality.exact
```

porque:

- el clip sigue la curva L^n;
- child, blur y silueta coinciden;
- evita la aproximación de rounded rectangle.

Para `continuousRoundedRectangle`:

- utilizar default salvo diferencia visible;
- evitar `exact` por costar una capa adicional sin beneficio perceptible normal.

---

# 10. Impeller

## 10.1 Ruta preferida

En dispositivos modernos:

```dart
LiquidGlassLens(
  style: RoluLiquidGlassStyles.standardCard,
  child: child,
)
```

---

## 10.2 Ventajas

- live backdrop;
- integración directa;
- menor necesidad de background provider;
- refracción del contenido real;
- blending optimizado;
- clip tight para blur en Impeller en versiones recientes.

---

## 10.3 Validación

Ejecutar en dispositivo físico.

Android:

```bash
flutter run --profile
```

iOS:

```bash
flutter run --profile
```

Observar logs y comportamiento real.

---

# 11. Skia

## 11.1 Provider

```dart
LiquidGlassView(
  backgroundWidget: const RoluBackground(),
  child: const RoluGlassContent(),
)
```

---

## 11.2 Captura realtime

Usar cuando:

- el fondo se desplaza;
- existe video;
- hay animación;
- el contenido cambia frecuentemente;
- el dock refracta un feed.

```dart
LiquidGlassView(
  backgroundWidget: const RoluBackground(),
  realTimeCapture: true,
  useSync: true,
  pixelRatio: 0.8,
  child: const RoluGlassContent(),
)
```

---

## 11.3 Captura snapshot

Usar cuando:

- el fondo es estático;
- modal;
- pantalla de settings;
- fondo decorativo inmóvil;
- panel aislado.

```dart
final controller = LiquidGlassViewController();

LiquidGlassView(
  controller: controller,
  backgroundWidget: const RoluBackground(),
  realTimeCapture: false,
  child: const RoluGlassContent(),
)
```

Refrescar:

```dart
await controller.captureOnce();
```

---

## 11.4 Pixel ratio

Guía:

```yaml
skia_capture:
  quality:
    pixel_ratio: 0.8–1.0
    use_sync: true
  balanced:
    pixel_ratio: 0.7–0.8
    use_sync: true
  performance:
    pixel_ratio: 0.5–0.7
    use_sync: false
```

---

## 11.5 Blur en Skia

No usar blur extremo como default.

La documentación indica que:

- el blur alto en la ruta Skia puede ser costoso;
- valores por encima de aproximadamente 7 pueden divergir del aspecto de backdrop blur real;
- no existe clamp obligatorio;
- el equipo debe medir antes de elevarlo.

Política Rolu:

```yaml
skia_blur:
  default_max: 7
  experimental_max: 10
  production_above_7:
    requires:
      - benchmark
      - visual_review
      - device_matrix
```

---

# 12. LiquidGlassView global o local

## 12.1 Global

Usar `LiquidGlassScaffold` o `LiquidGlassView` de nivel alto si:

- muchas lentes necesitan el mismo fondo;
- el feed está detrás del dock;
- se utiliza BottomNav refractiva;
- se requieren rutas Skia consistentes.

---

## 12.2 Local

Usar un provider local si:

- una sola región requiere refracción;
- modal aislado;
- panel estático;
- widget demo;
- optimización por región.

---

## 12.3 Regla

No capturar toda la pantalla si solo una región necesita glass.

---

# 13. Wrapper Rolu

```dart
import 'package:flutter/material.dart';
import 'package:liquid_glass_easy/liquid_glass_easy.dart';

class RoluGlassLens extends StatelessWidget {
  const RoluGlassLens({
    required this.child,
    this.style = RoluLiquidGlassStyles.standardCard,
    this.visible = true,
    super.key,
  });

  final Widget child;
  final LiquidGlassStyle style;
  final bool visible;

  @override
  Widget build(BuildContext context) {
    return LiquidGlassLens(
      visibility: visible,
      style: style,
      child: child,
    );
  }
}
```

---

# 14. Adaptive Superellipse Dock

## 14.1 Integración preferida

No adoptar directamente `LiquidGlassBottomNavBar` si impide el morph:

```text
NAVBAR ⇄ COMPOSER
```

RASD requiere shell personalizada.

Usar:

```dart
LiquidGlassLens(
  style: RoluLiquidGlassStyles.adaptiveDock,
  child: AdaptiveDockContent(...),
)
```

---

## 14.2 Bottom nav prefabricada

`LiquidGlassBottomNavBar` puede utilizarse:

- para prototipos;
- para pantallas no RASD;
- para validar aspecto;
- si sus capacidades cumplen.

En Impeller standalone:

```dart
LiquidGlassBottomNavBar.withImpeller(
  items: items,
  selectedIndex: index,
  onChanged: onChanged,
)
```

En Skia:

- preferir `LiquidGlassScaffold`;
- proporcionar body real;
- permitir capture pipeline.

---

# 15. LiquidGlassBlender

## 15.1 Propósito

Fusiona entre 2 y 6 descendientes `LiquidGlassLens` en una superficie metaball.

Uso en Rolu:

- Liquid Utility Deck;
- controles combinables;
- módulos que se atraen;
- panel estilo Control Center;
- botones que se unen al acercarse;
- transición `+` hacia herramientas.

---

## 15.2 Ejemplo

```dart
LiquidGlassView(
  backgroundWidget: background,
  child: LiquidGlassBlender(
    smoothness: 56,
    style: const LiquidGlassStyle(
      shape: LiquidGlassShape.squircle(
        cornerRadius: 28,
        clipQuality: LiquidGlassClipQuality.exact,
      ),
    ),
    child: const Stack(
      children: [
        Positioned(
          left: 40,
          top: 80,
          child: SizedBox(
            width: 120,
            height: 120,
            child: LiquidGlassLens(),
          ),
        ),
        Positioned(
          left: 120,
          top: 110,
          child: SizedBox(
            width: 100,
            height: 100,
            child: LiquidGlassLens(),
          ),
        ),
      ],
    ),
  ),
)
```

---

## 15.3 Límites

```yaml
blender:
  minimum_lenses: 2
  maximum_lenses: 6
```

No exceder seis sin:

- profiling;
- prueba en Skia;
- revisión visual;
- fallback.

---

## 15.4 Rendimiento

El blending:

- está optimizado mejor en Impeller;
- puede costar más en Skia;
- debe limitar área;
- no debe cubrir la pantalla completa innecesariamente;
- debe desactivarse cuando no es visible.

---

## 15.5 Debug clip bounds

Durante desarrollo:

```dart
LiquidGlassBlender(
  debugClipBounds: true,
  ...
)
```

Usarlo para:

- confirmar región tight;
- detectar blur de pantalla completa;
- identificar overdraw;
- optimizar límites.

Desactivarlo en release.

---

# 16. Borders

## 16.1 OpticalBorder

Es el modo preferido para Rolu.

```dart
OpticalBorder(
  borderSaturation: 1.15,
  ambientIntensity: 1.0,
  borderSolidity: 0.0,
)
```

---

## 16.2 Por qué

- adapta el rim al fondo;
- produce highlight óptico;
- mantiene relación con la refracción;
- encaja con Liquid Glass;
- reduce apariencia de borde pintado.

---

## 16.3 Límites

```yaml
optical_border:
  border_saturation:
    default: 1.15
    max_recommended: 1.6
  ambient_intensity:
    default: 1.0
    high_contrast: 1.4
  border_solidity:
    default: 0.0
    high_contrast: 0.25
```

---

## 16.4 ClassicBorder

Usar cuando:

- se requiere control de color;
- fondo poco fiable;
- fallback;
- debug;
- high contrast;
- estilo editorial específico.

```dart
ClassicBorder(
  borderSoftness: 2.0,
  shadowColor: const Color(0x1A000000),
)
```

---

# 17. Refraction policy

## 17.1 Distortion

```yaml
distortion:
  subtle: 0.06
  standard: 0.10
  expressive: 0.14
  max_default: 0.16
```

Valores altos pueden:

- dificultar lectura;
- distraer;
- aumentar coste;
- parecer gimmick.

---

## 17.2 Distortion width

```yaml
distortion_width:
  compact: 22
  standard: 30
  large: 36
```

---

## 17.3 Magnification

```yaml
magnification:
  static: 1.0
  hover: 1.02
  pressed: 1.03
  expressive_max: 1.06
```

No usar magnificación fuerte en texto.

---

## 17.4 Chromatic aberration

```yaml
chromatic_aberration:
  off: 0.0
  subtle: 0.0015
  standard: 0.003
  max_default: 0.004
```

Debe sentirse óptica, no glitch.

---

## 17.5 Refraction mode

Preferir:

```text
shapeRefraction
```

para squircles.

Usar radial:

- lentes circulares;
- monedas;
- orbes;
- elementos explícitamente radiales.

---

# 18. Visibility

`visibility: false`:

- oculta inmediatamente;
- elimina child;
- evita costo de backdrop.

```dart
LiquidGlassLens(
  visibility: isVisible,
  style: style,
  child: child,
)
```

---

## 18.1 Regla

No mantener lentes invisibles renderizando.

---

## 18.2 Animación

El paquete no anima automáticamente `visibility`.

Envolver:

```dart
AnimatedOpacity(
  opacity: isVisible ? 1 : 0,
  duration: const Duration(milliseconds: 180),
  child: LiquidGlassLens(
    visibility: isVisible,
    style: style,
    child: child,
  ),
)
```

Evitar mantener `visibility: true` durante largos fades invisibles.

---

# 19. Lenses y scrollables

## 19.1 Preferencia

La lente debe flotar sobre el contenido.

Correcto:

```text
Stack
 ├─ ListView
 └─ LiquidGlassLens
```

Desaconsejado:

```text
ListView
 └─ LiquidGlassLens como item
```

---

## 19.2 Razón

La lente está diseñada para refractar contenido que pasa detrás.

Dentro del scroll:

- se mueve con el contenido;
- puede causar problemas de overscroll;
- aumenta costo;
- rompe la metáfora.

---

## 19.3 Android overscroll

Si es indispensable:

```dart
ScrollConfiguration(
  behavior: const MaterialScrollBehavior().copyWith(
    overscroll: false,
  ),
  child: ListView(
    children: const [
      // lens
    ],
  ),
)
```

---

# 20. Componentes prefabricados

## 20.1 LiquidGlassButton

Usar para:

- prototipo;
- acciones aisladas;
- botones simples.

Debe adaptarse al sistema squircle.

---

## 20.2 LiquidGlassSlider

Self-contained.

Puede utilizarse sin `LiquidGlassView`.

---

## 20.3 LiquidGlassToggle

Self-contained.

Puede utilizarse sin `LiquidGlassView`.

---

## 20.4 LiquidGlassAppBar

- Impeller: puede funcionar sobre live backdrop;
- Skia: necesita provider.

---

## 20.5 LiquidGlassTabBar

Misma política que AppBar.

---

## 20.6 LiquidGlassScaffold

Usar cuando:

- se necesita pipeline integrado;
- body y barras comparten captura;
- se soporta Skia;
- la arquitectura encaja.

---

## 20.7 LiquidGlassDraggable

Útil para:

- Utility Deck;
- lentes reordenables;
- demos;
- bloques movibles.

---

## 20.8 LiquidGlassJelly

Útil para:

- squash/stretch;
- presión;
- controles maleables;
- haptics visuales.

No sustituye la máquina de estados de producto.

---

# 21. Calidad adaptativa

## 21.1 Tiers

```dart
enum RoluGlassQuality {
  full,
  balanced,
  reduced,
  frosted,
  solid,
}
```

---

## 21.2 Full

```yaml
distortion: 0.10–0.14
blur: high-but-profiled
chromatic_aberration: 0.003
optical_border: true
blender: enabled
```

---

## 21.3 Balanced

```yaml
distortion: 0.08–0.10
blur: medium
chromatic_aberration: 0.0015
optical_border: true
blender: limited
```

---

## 21.4 Reduced

```yaml
distortion: 0.04–0.06
blur: low
chromatic_aberration: 0
optical_border: simplified
blender: disabled
```

---

## 21.5 Frosted

```yaml
refraction: unavailable
blur: moderate
tint: stronger
border: visible
```

---

## 21.6 Solid

```yaml
blur: 0
distortion: 0
surface: Slate Glass
shape: squircle
```

La geometría se conserva aunque el efecto se degrade.

---

# 22. Detector de calidad

Factores:

- engine;
- plataforma;
- dispositivo;
- FPS medido;
- thermal state;
- battery saver;
- reduce transparency;
- reduce motion;
- video en fondo;
- cantidad de lentes;
- área total;
- Skia pixel ratio.

---

## 22.1 Hysteresis

No cambiar de tier en cada frame.

Ejemplo:

```yaml
degrade_after:
  sustained_bad_frames: 30

upgrade_after:
  sustained_good_seconds: 10
```

---

# 23. Integración con colores Rolu

## 23.1 Paleta

```text
Graphite Mist  #17191D
Soft Graphite  #1E2127
Slate Glass    #252A32
Mist Line      #313743
Red Panda Ember #E6533C
Ember Glow      #FF6A4D
Burnt Red       #C63D2F
Soft Fur Orange #F08A5B
Snow White      #F5F7FA
Cool Silver     #A9B0BC
Muted Gray      #7D8592
Frost Gray      #C8CED8
```

---

## 23.2 Tints

```dart
const LiquidGlassAppearance(
  color: Color(0x1AFFFFFF),
)
```

Identidad:

```dart
const LiquidGlassAppearance(
  color: Color(0x22E6533C),
)
```

No introducir nuevos hex.

---

# 24. Integración con Rive

Rive puede vivir dentro de la lente:

```dart
LiquidGlassLens(
  style: RoluLiquidGlassStyles.standardCard,
  child: RiveAnimation.asset(
    'assets/rive/roleplay_tools.riv',
  ),
)
```

---

## 24.1 Reglas

- limitar animation FPS si es necesario;
- evitar varios Rive complejos detrás de varios shaders;
- recortar con squircle;
- medir GPU;
- pausar animaciones fuera de vista;
- no combinar metaball + blur alto + múltiples Rive sin benchmark.

---

# 25. Estructura de assets

```text
assets/
├── backgrounds/
├── images/
├── rive/
├── shaders/
└── liquid_glass/
```

El paquete incluye sus shaders; no copiarlos ni modificarlos salvo fork formal.

---

# 26. Pubspec completo de ejemplo

```yaml
name: rolu
description: Premium social and roleplay app.
publish_to: none

environment:
  sdk: ">=3.0.0 <4.0.0"

dependencies:
  flutter:
    sdk: flutter

  liquid_glass_easy: ^3.3.1

dev_dependencies:
  flutter_test:
    sdk: flutter

  flutter_lints: any

flutter:
  uses-material-design: true

  assets:
    - assets/backgrounds/
    - assets/images/
    - assets/rive/
```

No copiar rangos SDK sin verificar el proyecto real.

No usar `any` en producción; el ejemplo debe sustituirse por la versión aprobada del proyecto.

---

# 27. Limpieza después de instalar

Solo si existen problemas:

```bash
flutter clean
flutter pub get
```

No ejecutar `flutter clean` en cada cambio.

---

# 28. Compilación

## Android

```bash
flutter build apk --debug
flutter build apk --profile
flutter build appbundle --release
```

---

## iOS

```bash
flutter build ios --debug
flutter build ios --profile
flutter build ipa --release
```

---

## Web

```bash
flutter build web --release
```

---

## Desktop

```bash
flutter build linux --release
flutter build macos --release
flutter build windows --release
```

Ejecutar solo en hosts compatibles.

---

# 29. CI

## 29.1 Pipeline mínimo

```yaml
steps:
  - checkout
  - install_flutter
  - flutter_pub_get
  - flutter_analyze
  - flutter_test
  - build_target
```

---

## 29.2 Comandos

```bash
flutter pub get
dart format --output=none --set-exit-if-changed .
flutter analyze
flutter test
```

---

## 29.3 Lockfile

CI debe fallar si:

- `pubspec.yaml` cambió;
- `pubspec.lock` no está actualizado;
- resolución difiere;
- paquete no está presente.

---

# 30. Pruebas

## 30.1 Unit

Probar:

- quality tier;
- style mapping;
- engine policy;
- Skia config;
- fallback;
- token usage.

---

## 30.2 Widget

Probar:

- lens visible;
- lens hidden;
- child clipped;
- squircle;
- style override;
- semantics;
- Utility Deck;
- RASD;
- slider;
- toggle.

---

## 30.3 Golden

Casos:

- Impeller-equivalent visual baseline;
- frosted fallback;
- solid fallback;
- squircle 20;
- squircle 24;
- squircle 28;
- OpticalBorder;
- ClassicBorder;
- high contrast;
- dark background;
- bright background.

---

## 30.4 Performance

Medir:

- una lente;
- tres lentes;
- seis lentes;
- blender;
- feed detrás;
- video;
- Rive;
- scroll;
- Skia realtime;
- Skia snapshot;
- pixelRatio 1.0;
- pixelRatio 0.7;
- pixelRatio 0.5.

---

# 31. KPIs

```yaml
performance:
  60hz:
    frame_budget_ms: 16.67
    jank_target: "<0.5%"
  120hz:
    frame_budget_ms: 8.33
    jank_target: "<1.0% on target devices"

startup:
  shader_stutter_visible: false

quality:
  black_lens_incidents: 0
  clipped_child_mismatch: 0
  unreadable_text_incidents: 0
  unsupported_engine_crash: 0
```

---

# 32. Shader warmup

Probar primera aparición.

Si existe stutter:

- precargar pantalla;
- mostrar lente pequeña antes;
- preparar shaders;
- limitar primera transición;
- registrar frame timing;
- no ocultar el problema con delays arbitrarios.

---

# 33. Accessibility

## 33.1 Reduce transparency

Degradar:

```text
Full/Balanced → Frosted/Solid
```

---

## 33.2 Reduce motion

- reducir jelly;
- reducir magnification;
- reducir morph;
- conservar estados.

---

## 33.3 Contrast

No depender de refracción para contraste.

Texto:

- Snow White;
- Cool Silver;
- Frost Gray;
- backgrounds estabilizados.

---

## 33.4 Semantics

`LiquidGlassLens` es una superficie visual.

La semántica debe estar en:

- botones;
- textos;
- sliders;
- toggles;
- navegación.

---

# 34. Seguridad

El paquete es visual, pero revisar:

- licencia;
- versión;
- changelog;
- dependencias transitivas;
- código nativo;
- shaders;
- red;
- permisos.

No otorgar permisos extra solo por instalarlo.

---

# 35. Actualizaciones

## 35.1 Antes de actualizar

1. leer changelog;
2. revisar breaking changes;
3. revisar engine behavior;
4. actualizar branch;
5. ejecutar pruebas;
6. comparar goldens;
7. medir;
8. validar Skia;
9. validar Impeller;
10. aprobar.

---

## 35.2 Comando

```bash
flutter pub upgrade liquid_glass_easy
```

No usar en main sin revisión.

---

## 35.3 Major version

Para `4.x`:

- crear migración;
- no confiar en compatibilidad;
- revisar APIs;
- ejecutar rollout;
- actualizar esta skill.

---

# 36. Rollback

## 36.1 Código

```bash
git revert <commit>
```

---

## 36.2 Versión

Restaurar:

```yaml
liquid_glass_easy: ^3.3.1
```

y lockfile aprobado.

---

## 36.3 Feature flag

```yaml
liquid_glass_enabled: true
liquid_glass_blender_enabled: true
liquid_glass_dynamic_refraction_enabled: true
```

Fallback:

```yaml
liquid_glass_enabled: false
```

Debe activar superficie sólida Rolu.

---

# 37. Troubleshooting

## 37.1 Import no encontrado

```bash
flutter pub get
```

Verificar:

```yaml
dependencies:
  liquid_glass_easy: ^3.3.1
```

Reiniciar analyzer.

---

## 37.2 Lens negra en scroll

Posible overscroll Android.

Aplicar:

```dart
ScrollConfiguration(
  behavior: const MaterialScrollBehavior().copyWith(
    overscroll: false,
  ),
  child: scrollable,
)
```

Preferir lente flotante.

---

## 37.3 Sin refracción en Skia

Verificar:

- existe `LiquidGlassView`;
- existe `backgroundWidget`;
- lens está dentro de `child`;
- captura está actualizada;
- realTimeCapture corresponde al caso.

---

## 37.4 Solo frosted

Puede indicar:

- Skia sin provider;
- live backdrop no disponible;
- fallback esperado.

---

## 37.5 Blur lento

Reducir:

- blur;
- tamaño;
- pixelRatio;
- capture rate;
- número de lentes;
- blender;
- Rive simultáneo.

---

## 37.6 Borde no coincide

Para squircle:

```dart
clipQuality: LiquidGlassClipQuality.exact
```

Asegurar estilo único.

---

## 37.7 Child cortado

Añadir padding interno.

La lente recorta al shape completo.

---

## 37.8 No aparece

Comprobar:

```dart
visibility: true
```

y constraints.

---

## 37.9 Skia snapshot desactualizado

```dart
await controller.captureOnce();
```

---

# 38. Anti-patrones

## 38.1 Lentes dentro de cada list item

Prohibido como patrón general.

---

## 38.2 Blur extremo

No usar blur alto para “verse más premium”.

---

## 38.3 Distortion 0.5

Demasiado agresivo.

---

## 38.4 Chromatic aberration fuerte

Convierte glass en glitch.

---

## 38.5 Captura fullscreen realtime innecesaria

Costosa.

---

## 38.6 Seis lentes en todos lados

El límite técnico no es un objetivo visual.

---

## 38.7 Mezclar shapes

No usar:

- rounded rectangle;
- squircle;
- capsule;

sin jerarquía.

---

## 38.8 Uso directo disperso

No repetir `LiquidGlassStyle` en cada pantalla.

---

## 38.9 Sin fallback

Rechazar.

---

# 39. Lints conceptuales

Una auditoría debe detectar:

```text
LiquidGlassShape.roundedRectangle
LiquidGlassShape.continuousRoundedRectangle
LiquidGlassLens dentro de ListView
distortion > 0.16
chromaticAberration > 0.004
Skia sin LiquidGlassView
blender con más de 6 lenses
debugClipBounds true en release
style literal repetido
color no aprobado
cornerRadius no tokenizado
```

---

# 40. Códigos de auditoría

```text
RLGE001 — Dependency version is not ^3.3.1.
RLGE002 — pubspec.lock is missing or not committed.
RLGE003 — Squircle requires exact clip quality.
RLGE004 — Skia refraction requires LiquidGlassView.
RLGE005 — Lens inside scrollable requires review.
RLGE006 — Distortion exceeds Rolu production limit.
RLGE007 — Chromatic aberration exceeds Rolu production limit.
RLGE008 — LiquidGlassBlender exceeds six lenses.
RLGE009 — Debug clip bounds enabled outside debug.
RLGE010 — Style is hardcoded outside design system.
RLGE011 — Glass effect lacks reduced/solid fallback.
RLGE012 — Text contrast depends on background refraction.
RLGE013 — Capture pixel ratio exceeds approved budget.
RLGE014 — High Skia blur requires benchmark.
RLGE015 — Rounded rectangle violates superellipse-first policy.
```

---

# 41. Definition of Done

```yaml
dependency:
  pubspec: pass
  lockfile: pass
  import: pass

rendering:
  impeller: pass
  skia: pass
  frosted_fallback: pass
  solid_fallback: pass

geometry:
  squircle: pass
  exact_clip: pass
  radius_tokens: pass

integration:
  adaptive_dock: pass
  utility_deck: pass
  colors: pass
  rive: pass

quality:
  analyze: pass
  tests: pass
  golden: pass
  performance: pass
  accessibility: pass

operations:
  feature_flags: pass
  rollback: pass
  changelog_review: pass
```

---

# 42. Criterios de aceptación

Una implementación cumple si:

1. instala `^3.3.1`;
2. el lockfile está versionado;
3. compila;
4. importa;
5. funciona en Impeller;
6. funciona en Skia con provider;
7. degrada a frosted;
8. posee fallback sólido;
9. usa squircle;
10. usa clip exacto para squircle;
11. los radios usan tokens;
12. estilos están centralizados;
13. RASD usa shell personalizada;
14. Utility Deck puede usar Blender;
15. Blender no supera seis lentes;
16. no existen lentes costosas dentro de listas sin revisión;
17. blur Skia se mide;
18. pixelRatio se configura;
19. accessibility degrada efectos;
20. no hay hardcode visual;
21. no hay pantalla negra;
22. no hay jank crítico;
23. no se registran datos privados;
24. CI pasa;
25. rollback existe.

---

# 43. Criterios de rechazo

Rechazar si:

- versión distinta sin aprobación;
- `any`;
- lockfile omitido;
- uso Skia sin provider donde se exige refracción;
- squircle con clip aproximado visible;
- estilos duplicados;
- distortion excesivo;
- blur alto sin benchmark;
- glass en todos los list items;
- ausencia de fallback;
- texto ilegible;
- Blender fuera de límites;
- debug activo en release;
- dependencia actualizada sin changelog;
- RASD reemplazado por navbar genérica;
- forma rounded rectangle rompe RSGS;
- tests ausentes;
- solo se probó en debug.

---

# 44. Prompt operativo para IA

```text
Actúa como custodio de la integración de liquid_glass_easy 3.3.1 en Rolu.

Debes instalar exactamente:
liquid_glass_easy: ^3.3.1

Debes:
1. ejecutar o indicar flutter pub add liquid_glass_easy;
2. verificar pubspec.yaml;
3. conservar pubspec.lock;
4. importar package:liquid_glass_easy/liquid_glass_easy.dart;
5. usar LiquidGlassLens como API principal;
6. preferir Impeller;
7. usar LiquidGlassView en Skia cuando se requiera refracción;
8. proporcionar frosted y solid fallback;
9. usar LiquidGlassShape.squircle con clipQuality exact;
10. centralizar LiquidGlassStyle;
11. usar solo colores Rolu;
12. respetar Rolu Superellipse Geometry System;
13. no colocar lentes en scrollables salvo excepción;
14. limitar LiquidGlassBlender a 2–6 lenses;
15. medir blur y capture en Skia;
16. mantener distortion <= 0.16;
17. mantener chromaticAberration <= 0.004;
18. añadir accessibility;
19. añadir tests;
20. añadir rollback.

No debes:
- usar estilos hardcoded por pantalla;
- depender de roundedRectangle como forma principal;
- subir blur sin benchmark;
- omitir Skia;
- probar solo en debug;
- perder legibilidad por conservar transparencia.

Devuelve:
- comandos;
- diff de pubspec;
- imports;
- arquitectura;
- código;
- configuración Impeller;
- configuración Skia;
- fallbacks;
- rendimiento;
- tests;
- riesgos;
- criterios de aceptación.
```

---

# 45. Formato de respuesta obligatorio

```yaml
liquid_glass_installation:
  package:
    name: liquid_glass_easy
    requested_version: ^3.3.1
    resolved_version:
    lockfile_committed:

  commands:
    - flutter pub add liquid_glass_easy
    - flutter pub get

  import:
    value: "package:liquid_glass_easy/liquid_glass_easy.dart"

  engine_policy:
    preferred: Impeller
    skia_provider:
    frosted_fallback:
    solid_fallback:

  geometry:
    shape: squircle
    clip_quality: exact
    radius_token:

  style:
    centralized:
    optical_border:
    distortion:
    distortion_width:
    magnification:
    chromatic_aberration:

  performance:
    quality_tier:
    skia_pixel_ratio:
    realtime_capture:
    blender_lens_count:
    benchmark_required:

  accessibility:
    reduce_motion:
    reduce_transparency:
    high_contrast:

  testing:
    analyze:
    unit:
    widget:
    golden:
    performance:
    physical_devices:

  risks:
    - risk:
      mitigation:

  acceptance:
    status:
    missing:
```

---

# 46. Instalación resumida

```bash
flutter pub add liquid_glass_easy
```

Verificar:

```yaml
dependencies:
  liquid_glass_easy: ^3.3.1
```

Importar:

```dart
import 'package:liquid_glass_easy/liquid_glass_easy.dart';
```

Primera lente:

```dart
LiquidGlassLens(
  style: const LiquidGlassStyle(
    shape: LiquidGlassShape.squircle(
      cornerRadius: 24,
      clipQuality: LiquidGlassClipQuality.exact,
    ),
  ),
  child: const Center(
    child: Text('Rolu'),
  ),
)
```

---

# 47. Decisión final

> **Rolu adoptará `liquid_glass_easy 3.3.1` mediante una capa propia de design system, utilizando `LiquidGlassLens` como primitiva, Impeller como ruta preferida, `LiquidGlassView` como proveedor para Skia, squircles con clip exacto como geometría oficial y fallbacks frosted/solid como requisito de producción.**

La dependencia no debe controlar la arquitectura visual de Rolu.

Rolu debe controlar:

- geometría;
- estilo;
- color;
- estados;
- accesibilidad;
- calidad;
- rendimiento;
- fallback.

El paquete proporciona la tecnología de vidrio.

El design system de Rolu define el producto.

---
name: rolu-superellipse-geometry-system
title: "Rolu Superellipse Geometry System"
short_name: "RSGS"
version: "1.0.0"
status: "Production Candidate"
language: "es-419"
artifact_type: "AI design-and-coding skill"
product:
  name: "Rolu"
  category:
    - "Social"
    - "Roleplay"
    - "Premium Gen Z App"
design_direction:
  - "Apple-inspired restraint"
  - "Twenty Pixels Radius philosophy"
  - "Parametric continuous curves"
  - "Superellipse-first geometry"
  - "Squircle-native components"
  - "Liquid Glass compatible"
platforms:
  - "Flutter"
  - "iOS"
  - "Android"
  - "Web"
owners:
  - "Product Design"
  - "Design Systems"
  - "Frontend Engineering"
  - "Accessibility"
  - "Quality Engineering"
---

# ROLU SUPERELLIPSE GEOMETRY SYSTEM

## Parametric Curves, Squircles y Twenty Pixels Radius

> **Propósito:** establecer una gramática geométrica única para Rolu, donde botones, cards, paneles, campos de entrada, modales, docks, controles, contenedores e interfaces Liquid Glass utilicen curvas superellipse continuas en lugar de rectángulos redondeados tradicionales.

---

# 0. Contrato de la skill

## 0.1 Objetivo

Esta skill debe ser utilizada por:

- asistentes de código;
- agentes de diseño;
- generadores de UI;
- sistemas de design review;
- equipos Flutter;
- diseñadores Figma;
- auditores visuales;
- herramientas de lint;
- generadores de componentes;
- sistemas de documentación.

Su función es impedir que la interfaz de Rolu se degrade hacia una colección inconsistente de:

- rectángulos redondeados;
- cápsulas;
- círculos arbitrarios;
- cards con radios diferentes;
- contornos sin continuidad;
- componentes genéricos de Material;
- formas desconectadas del lenguaje visual de la app.

---

## 0.2 Regla central

> **Toda superficie rectangular o cuadrada debe interpretarse como una superellipse, salvo que exista una excepción funcional documentada.**

Esto incluye:

- botones;
- cards;
- modales;
- sheets;
- inputs;
- navbar;
- chips;
- badges;
- icon containers;
- tiles;
- media previews;
- menús;
- pickers;
- paneles;
- dialogs;
- widgets;
- overlays;
- controles;
- bloques Liquid Glass;
- módulos del Utility Deck;
- celdas;
- indicadores;
- barras;
- superficies flotantes.

---

## 0.3 Principio de producto

```text
No usamos esquinas redondeadas.
Usamos continuidad geométrica.
```

Una esquina redondeada tradicional añade un arco circular a un rectángulo.

Una superellipse:

- integra la curva con los lados;
- evita una unión visual brusca;
- produce una transición óptica continua;
- se percibe más refinada;
- conserva mayor volumen útil;
- permite radios amplios sin parecer una cápsula;
- escala mejor entre componentes.

---

## 0.4 Resultado esperado

Toda interfaz creada con esta skill debe sentirse:

- coherente;
- premium;
- táctil;
- moderna;
- suave;
- precisa;
- reconocible;
- orgánica;
- disciplinada;
- compatible con Liquid Glass;
- inspirada en la filosofía de producto de Apple sin copiar componentes exactos.

---

# 1. Filosofía geométrica

## 1.1 La geometría es identidad

En Rolu, la forma no es decoración.

La geometría comunica:

- jerarquía;
- materialidad;
- interacción;
- agrupación;
- profundidad;
- permanencia;
- movilidad;
- estado;
- relación entre objetos.

Todos los componentes deben parecer parte del mismo universo físico.

---

## 1.2 Apple-inspired, no Apple-copied

La referencia a Apple se interpreta mediante principios:

- curvas continuas;
- geometría óptica;
- reducción de ruido;
- consistencia entre hardware y software;
- superficies que parecen objetos completos;
- radios deliberados;
- proporciones controladas;
- detalles que desaparecen cuando funcionan correctamente.

No se deben copiar:

- componentes propietarios;
- layouts exactos;
- assets;
- iconos;
- nombres;
- dimensiones sin adaptación;
- efectos visuales específicos de plataforma.

---

## 1.3 Twenty Pixels Radius

La filosofía de **Twenty Pixels Radius** no significa que todos los componentes deban utilizar exactamente 20 px.

Significa que:

> **20 px funciona como centro óptico del lenguaje geométrico.**

Es el punto de referencia para:

- controles medianos;
- botones estándar;
- cards compactas;
- inputs;
- bloques interactivos;
- tiles;
- pequeñas superficies Liquid Glass.

La escala completa debe construirse alrededor de este valor.

---

## 1.4 Declaración de diseño

```text
20 px no es una constante rígida.
Es el centro gravitacional de la geometría de Rolu.
```

---

# 2. Modelo matemático

## 2.1 Superellipse

La superellipse se define mediante:

\[
\left|\frac{x}{a}\right|^n +
\left|\frac{y}{b}\right|^n = 1
\]

Donde:

- `a` representa el semieje horizontal;
- `b` representa el semieje vertical;
- `n` controla la forma;
- `n = 2` produce una elipse;
- `n > 2` produce una forma más cuadrada;
- `n < 2` produce una forma más puntiaguda u orgánica.

---

## 2.2 Squircle

Un squircle es una superellipse donde:

```text
a ≈ b
n > 2
```

En interfaces, el término squircle puede usarse de forma amplia para referirse a un cuadrado o rectángulo con continuidad superellipse.

---

## 2.3 Exponente recomendado

```yaml
parametric_curve:
  default_exponent: 4.0
  preferred_range:
    min: 3.5
    max: 5.5
  expressive_range:
    min: 3.0
    max: 6.0
```

Interpretación:

| Exponente | Sensación |
|---:|---|
| 2.0 | Elipse o círculo |
| 3.0 | Orgánico y suave |
| 4.0 | Squircle equilibrado |
| 5.0 | Más estructural |
| 6.0 | Más rectangular |
| > 6.0 | Demasiado rígido para uso general |

---

## 2.4 Exponente por componente

```yaml
exponent_map:
  icon_container: 4.0
  compact_button: 4.0
  standard_button: 4.2
  card: 4.5
  modal: 4.8
  bottom_dock: 4.6
  utility_block: 4.2
  media_tile: 4.4
  expressive_roleplay_block: 3.8
```

La implementación puede no exponer directamente `n`, pero debe conservar la intención visual.

---

# 3. Jerarquía de formas

## 3.1 Forma primaria

```yaml
primary_shape:
  family: superellipse
  default: rounded_superellipse
```

---

## 3.2 Formas permitidas

- superellipse rectangular;
- squircle;
- círculo;
- elipse;
- línea;
- forma orgánica contextual;
- curva paramétrica;
- píldora solo en casos específicos;
- iconografía libre dentro de un contenedor squircle.

---

## 3.3 Formas restringidas

- rectángulo con esquinas agudas;
- `BorderRadius.circular()` usado como aproximación final;
- cápsula genérica;
- octágonos decorativos;
- polígonos arbitrarios;
- formas distintas por pantalla;
- corners mezclados sin jerarquía.

---

## 3.4 Excepciones permitidas

Un círculo puede usarse para:

- avatar;
- punto de presencia;
- indicador;
- progreso circular;
- dial;
- control radial;
- moneda;
- dado esférico animado;
- botón que debe leerse explícitamente como círculo.

Una cápsula puede usarse para:

- estado temporal;
- tag extremadamente corto;
- indicador de progreso;
- toggle track;
- selector binario;
- timer compacto;
- badge de estado.

Toda excepción debe tener función semántica.

---

# 4. Escala de radios

## 4.1 Tokens oficiales

```yaml
geometry:
  radius:
    none: 0
    micro: 6
    tiny: 8
    small: 12
    compact: 16
    standard: 20
    large: 24
    xlarge: 28
    xxlarge: 32
    hero: 40
    immersive: 48
```

---

## 4.2 Filosofía

| Token | Uso |
|---|---|
| `micro` | detalles pequeños |
| `tiny` | badges, mini indicadores |
| `small` | chips, mini controles |
| `compact` | icon buttons |
| `standard` | botones, inputs |
| `large` | cards compactas |
| `xlarge` | cards prominentes |
| `xxlarge` | modales y panels |
| `hero` | superficies hero |
| `immersive` | escenas y contenedores grandes |

---

## 4.3 Regla Twenty Pixels

Usar `20 px` como default cuando:

- la altura está entre 44 y 64 px;
- el componente es interactivo;
- debe sentirse premium;
- no es un círculo;
- no es una cápsula;
- debe conservar laterales perceptiblemente rectos.

---

# 5. Relación tamaño-radio

## 5.1 Regla base

```text
radius ≈ min(width, height) × k
```

Donde:

```yaml
k:
  compact_control: 0.32–0.38
  standard_control: 0.34–0.42
  card: 0.14–0.24
  modal: 0.08–0.16
  hero_surface: 0.06–0.12
```

---

## 5.2 Tabla recomendada

| Altura | Radio recomendado |
|---:|---:|
| 20 | 6 |
| 24 | 8 |
| 28 | 10 |
| 32 | 12 |
| 36 | 14 |
| 40 | 16 |
| 44 | 16–18 |
| 48 | 18–20 |
| 52 | 20 |
| 56 | 20–22 |
| 60 | 22 |
| 64 | 24 |
| 72 | 24–28 |
| 80 | 28 |
| 96 | 28–32 |
| 120 | 32 |
| 160 | 36–40 |
| 240+ | 40–48 |

---

## 5.3 Saturación del radio

Cuando un componente crece, el radio no debe crecer indefinidamente.

Ejemplo:

```text
altura 64 → radio 24
altura 96 → radio 30
altura 160 → radio 36
altura 300 → radio 44
```

Esto conserva estructura.

---

# 6. Curvas paramétricas

## 6.1 Principio

La forma debe definirse mediante parámetros, no valores aislados.

```yaml
shape:
  family: superellipse
  exponent: 4.0
  radius: 20
  optical_correction: enabled
  aspect_ratio_adaptation: enabled
```

---

## 6.2 Parámetros

- ancho;
- alto;
- exponente;
- radio óptico;
- radio geométrico;
- densidad visual;
- material;
- estado;
- escala;
- proximidad;
- agrupación;
- animación;
- accesibilidad.

---

## 6.3 Radio óptico

El valor numérico no siempre coincide con la percepción.

Un radio puede ajustarse para:

- iconos densos;
- backgrounds brillantes;
- bordes gruesos;
- componentes pequeños;
- superficies translúcidas;
- contraste elevado.

---

## 6.4 Corrección óptica

```yaml
optical_adjustments:
  bright_surface:
    radius_delta: -1
  dark_surface:
    radius_delta: 0
  thick_border:
    radius_delta: +1
  dense_icon:
    radius_delta: +1
  tiny_component:
    radius_delta: -1
  hero_component:
    radius_delta: +2
```

---

# 7. Sistema de componentes

# 7.1 Botones

## Regla

Todos los botones rectangulares deben ser superellipse.

```yaml
button:
  shape: superellipse
  default_radius: 20
  default_exponent: 4.2
```

---

## Tamaños

| Tipo | Altura | Radio |
|---|---:|---:|
| mini | 32 | 12 |
| compact | 40 | 16 |
| standard | 48 | 20 |
| comfortable | 56 | 22 |
| large | 64 | 24 |

---

## Botón primario

```yaml
primary_button:
  height: 48
  radius: 20
  exponent: 4.2
```

---

## Botón secundario

```yaml
secondary_button:
  height: 44
  radius: 18
  exponent: 4.0
```

---

## Botón icon-only

Preferencia:

```yaml
icon_button:
  size: 44
  radius: 16
  shape: squircle
```

No usar círculo automáticamente.

---

## Cuándo usar círculo

Solo si:

- la acción es radial;
- el gesto se entiende mejor como punto;
- el icono necesita un contenedor circular;
- forma parte de un sistema circular explícito.

---

# 7.2 Cards

## Regla

```yaml
card:
  shape: superellipse
  default_radius: 24
  exponent: 4.5
```

---

## Escala

| Card | Radio |
|---|---:|
| compact | 20 |
| standard | 24 |
| elevated | 28 |
| hero | 32–40 |

---

## Nested cards

Una card dentro de otra debe usar un radio menor.

```text
outer radius = 28
inner radius = 20
```

Regla:

```text
innerRadius = outerRadius - 6 a 10 px
```

---

# 7.3 Inputs

## Regla

```yaml
input:
  height: 48–56
  radius: 20
  shape: superellipse
```

No usar cápsula completa.

---

## Multiline

```yaml
multiline_input:
  min_radius: 20
  max_radius: 28
  growth: vertical
  radius_saturation: enabled
```

---

# 7.4 Modales

```yaml
modal:
  radius: 28–36
  exponent: 4.8
```

La esquina debe sentirse más estructural que la de un botón.

---

# 7.5 Bottom sheets

```yaml
bottom_sheet:
  top_left: superellipse
  top_right: superellipse
  bottom: system_bound
  top_radius: 32
```

Si flota completamente:

```yaml
floating_sheet:
  radius: 32
```

---

# 7.6 Navbar / Dock

```yaml
adaptive_dock:
  height: 64
  radius: 27
  exponent: 4.6
```

No usar cápsula de 32 px.

---

# 7.7 Utility Deck

```yaml
utility_block:
  small:
    radius: 20
  medium:
    radius: 24
  large:
    radius: 28
  combined:
    radius: 28–32
```

---

# 7.8 Media tiles

```yaml
media_tile:
  radius: 20–24
  clip: superellipse
```

La imagen debe recortarse con la misma curva que la superficie.

---

# 7.9 Avatares

Avatares:

- círculo por defecto cuando representan una persona;
- squircle opcional para personajes, mundos o comunidades;
- nunca mezclar sin semántica.

---

# 7.10 Badges

```yaml
badge:
  compact:
    shape: capsule
  square:
    shape: squircle
    radius: 8
```

---

# 8. Jerarquía de radios

## 8.1 Regla de nesting

Cuando una superficie contiene otra:

```text
radio interno < radio externo
```

---

## 8.2 Fórmula

```text
innerRadius = max(8, outerRadius - inset × 0.5)
```

Ejemplo:

```text
outer radius = 28
inset = 16
inner radius ≈ 20
```

---

## 8.3 Prohibición

No utilizar el mismo radio exacto para:

- modal;
- card interna;
- botón;
- icon container.

Eso aplana la jerarquía.

---

# 9. Twenty Pixels Radius System

## 9.1 Centro geométrico

```yaml
twenty_pixels:
  canonical_radius: 20
  canonical_height: 48
  canonical_component:
    - button
    - input
    - tile
    - compact_card
```

---

## 9.2 Familia

```text
12 → micro
16 → compact
20 → standard
24 → elevated
28 → large
32 → modal
```

---

## 9.3 Regla para IA

Cuando no exista especificación:

```text
1. identificar el tamaño;
2. usar 20 px como referencia;
3. ajustar por escala;
4. aplicar superellipse;
5. validar nesting;
6. validar consistencia.
```

---

# 10. Liquid Glass

## 10.1 Compatibilidad

Liquid Glass requiere:

- continuidad;
- clipping exacto;
- borde consistente;
- highlights que respeten la curva;
- blur contenido;
- refracción integrada;
- shadows suaves.

---

## 10.2 Shell

```text
ClipRSuperellipse
  └── BackdropFilter
      └── DecoratedBox
          └── content
```

---

## 10.3 Borde

El borde debe seguir exactamente la misma superellipse.

No usar:

- `ClipRSuperellipse` externo;
- `Container` interno con `BorderRadius.circular`.

---

## 10.4 Highlight

El highlight especular debe:

- seguir el perímetro;
- suavizarse en esquinas;
- no parecer una línea circular pegada;
- reducir intensidad en superficies pequeñas.

---

# 11. Animación y morphing

## 11.1 Regla

Las formas deben interpolarse dentro de la misma familia.

Correcto:

```text
superellipse A → superellipse B
```

Incorrecto:

```text
rounded rectangle → circle → capsule
```

---

## 11.2 Parámetros animables

- ancho;
- alto;
- radio;
- exponente;
- blur;
- borde;
- opacidad;
- highlight;
- elevación;
- compresión.

---

## 11.3 Long press

Para indicar maleabilidad:

```yaml
pressed:
  scale_x: 1.02
  scale_y: 0.96
  radius_delta: +1
  duration: 120ms
```

---

## 11.4 Morph

```yaml
morph:
  duration: 240–420ms
  curve: emphasized_decelerate
  interruptible: true
```

---

# 12. Accesibilidad

## 12.1 Objetivos táctiles

La forma visual puede ser menor, pero el target debe ser:

```text
mínimo 44×44
preferido 48×48
```

---

## 12.2 Contraste de borde

En superficies glass:

- el borde no puede ser la única señal;
- selección debe incluir color, contenido o estado;
- high contrast puede usar superficie más sólida.

---

## 12.3 Reduce Motion

Mantener la forma, reducir:

- deformación;
- rebote;
- desplazamiento;
- morph complejo.

---

## 12.4 Escalado de texto

El radio no debe reducir el espacio de contenido.

Si el texto crece:

- aumentar altura;
- conservar radio dentro del rango;
- evitar cápsula;
- permitir multiline.

---

# 13. Flutter

## 13.1 Regla principal

Usar:

- `RoundedSuperellipseBorder`;
- `ClipRSuperellipse`;
- `RSuperellipse`;
- `Canvas.drawRSuperellipse` cuando sea necesario.

---

## 13.2 Prohibición

No usar como default:

```dart
BorderRadius.circular(20)
```

---

## 13.3 Tokens

```dart
import 'package:flutter/material.dart';

abstract final class RoluRadii {
  RoluRadii._();

  static const double none = 0;
  static const double micro = 6;
  static const double tiny = 8;
  static const double small = 12;
  static const double compact = 16;
  static const double standard = 20;
  static const double large = 24;
  static const double xLarge = 28;
  static const double xxLarge = 32;
  static const double hero = 40;
  static const double immersive = 48;
}
```

---

## 13.4 Shape factory

```dart
abstract final class RoluShapes {
  RoluShapes._();

  static RoundedSuperellipseBorder superellipse({
    double radius = RoluRadii.standard,
    BorderSide side = BorderSide.none,
  }) {
    return RoundedSuperellipseBorder(
      borderRadius: BorderRadius.circular(radius),
      side: side,
    );
  }
}
```

---

## 13.5 Botón

```dart
final ButtonStyle primaryButtonStyle = ButtonStyle(
  shape: WidgetStatePropertyAll(
    RoluShapes.superellipse(
      radius: RoluRadii.standard,
    ),
  ),
  minimumSize: const WidgetStatePropertyAll(
    Size.fromHeight(48),
  ),
);
```

---

## 13.6 Card

```dart
ShapeDecoration(
  color: AppColors.slateGlass,
  shape: RoluShapes.superellipse(
    radius: RoluRadii.large,
    side: const BorderSide(
      color: AppColors.mistLine,
      width: 1,
    ),
  ),
)
```

---

## 13.7 Clip

```dart
ClipRSuperellipse(
  borderRadius: BorderRadius.circular(
    RoluRadii.large,
  ),
  child: child,
)
```

---

## 13.8 Liquid Glass

```dart
ClipRSuperellipse(
  borderRadius: BorderRadius.circular(24),
  child: BackdropFilter(
    filter: ImageFilter.blur(
      sigmaX: 18,
      sigmaY: 18,
    ),
    child: DecoratedBox(
      decoration: ShapeDecoration(
        color: AppColors.slateGlass.withValues(alpha: 0.78),
        shape: RoluShapes.superellipse(
          radius: 24,
          side: BorderSide(
            color: AppColors.snowWhite.withValues(alpha: 0.20),
          ),
        ),
      ),
      child: child,
    ),
  ),
)
```

---

# 14. Componentes Flutter prohibidos sin adaptación

- `Card` con shape default;
- `ElevatedButton` default;
- `OutlinedButton` default;
- `TextButton` default;
- `FloatingActionButton` default;
- `Chip` default;
- `InputDecoration` default;
- `Dialog` default;
- `BottomSheet` default;
- `NavigationBar` default;
- `Container` con `BoxDecoration` redondeado;
- `ClipRRect` usado por conveniencia.

---

# 15. Design tokens

## 15.1 YAML

```yaml
shape:
  family:
    default: superellipse
    expressive: superellipse
    circular: circle
    status: capsule

  exponent:
    soft: 3.5
    standard: 4.0
    structured: 4.5
    modal: 4.8
    rigid: 5.5

  radius:
    none: 0
    micro: 6
    tiny: 8
    small: 12
    compact: 16
    standard: 20
    large: 24
    xlarge: 28
    xxlarge: 32
    hero: 40
    immersive: 48
```

---

## 15.2 JSON

```json
{
  "shape": {
    "family": {
      "default": "superellipse",
      "expressive": "superellipse",
      "circular": "circle",
      "status": "capsule"
    },
    "radius": {
      "none": 0,
      "micro": 6,
      "tiny": 8,
      "small": 12,
      "compact": 16,
      "standard": 20,
      "large": 24,
      "xlarge": 28,
      "xxlarge": 32,
      "hero": 40,
      "immersive": 48
    }
  }
}
```

---

# 16. CSS

CSS no ofrece una superellipse nativa universal equivalente a Flutter.

Opciones:

- `clip-path` con SVG path;
- mask SVG;
- border-radius como fallback;
- Houdini Paint API;
- canvas;
- SVG wrapper.

---

## 16.1 Fallback

```css
.rolu-shape {
  border-radius: 20px;
}
```

Este fallback no representa fidelidad completa.

---

## 16.2 SVG mask

```css
.rolu-superellipse {
  -webkit-mask: url("/shapes/superellipse-20.svg");
  mask: url("/shapes/superellipse-20.svg");
}
```

---

# 17. Figma

## 17.1 Tokens

Crear variables:

```text
radius/06
radius/08
radius/12
radius/16
radius/20
radius/24
radius/28
radius/32
radius/40
radius/48
```

---

## 17.2 Curvas

Cuando Figma no represente la misma superellipse:

- usar corner smoothing;
- utilizar smoothing consistente;
- documentar equivalencia;
- exportar path;
- no mezclar smoothing por componente.

---

## 17.3 Smoothing recomendado

```yaml
figma:
  corner_smoothing:
    default: 60%
    compact: 55%
    cards: 65%
    modal: 70%
```

Debe validarse visualmente contra Flutter.

---

# 18. Rive

## 18.1 Uso

Los assets Rive deben:

- utilizar contenedores squircle;
- respetar curvas del design system;
- animar dentro del clip;
- no sobresalir sin intención;
- mantener la silueta durante estados.

---

## 18.2 Inputs

Ejemplo:

```text
pressed
hovered
selected
expanded
morphProgress
```

---

## 18.3 Morphing

La forma puede usar:

- shape keys;
- path interpolation;
- mesh deformation;
- constraints.

No debe convertirse en una cápsula accidentalmente.

---

# 19. Auditoría automática

## 19.1 Detectar

```text
BorderRadius.circular(
ClipRRect(
RoundedRectangleBorder(
StadiumBorder(
CircleBorder(
```

No todos son errores, pero deben revisarse.

---

## 19.2 Reglas

### Error

- rectángulo redondeado en botón;
- card sin superellipse;
- input con cápsula;
- navbar con `StadiumBorder`;
- radius arbitrario;
- literal de radio fuera de tokens;
- nested shapes con mismo radio;
- clip y borde con formas distintas.

### Warning

- círculo usado para icon button;
- radius 18 no tokenizado;
- card hero con radio 20;
- modal con radio 16;
- superellipse con clipping costoso.

---

## 19.3 Mensajes

```text
RSGS001: Use RoundedSuperellipseBorder instead of RoundedRectangleBorder.
RSGS002: Replace ClipRRect with ClipRSuperellipse.
RSGS003: Radius literal is not a design token.
RSGS004: Nested radii do not express hierarchy.
RSGS005: Capsule shape requires semantic justification.
RSGS006: Circle shape requires semantic justification.
RSGS007: Border and clip geometry mismatch.
RSGS008: Component violates Twenty Pixels Radius scale.
```

---

# 20. Algoritmo de decisión para IA

## Paso 1

Identificar el tipo:

- button;
- card;
- input;
- modal;
- dock;
- tile;
- icon container;
- badge;
- avatar;
- panel.

## Paso 2

Identificar tamaño:

- micro;
- compact;
- standard;
- large;
- hero.

## Paso 3

Asignar forma:

```text
rectangular component → superellipse
square component → squircle
identity portrait → circle
status → capsule
```

## Paso 4

Seleccionar radio.

## Paso 5

Validar nesting.

## Paso 6

Validar estado animado.

## Paso 7

Validar clipping.

## Paso 8

Emitir código con tokens.

---

# 21. Reglas obligatorias para IA

1. No utilizar `BorderRadius.circular` como solución final.
2. No utilizar `ClipRRect` como solución final.
3. No usar radios aleatorios.
4. Usar `20 px` como referencia central.
5. Usar superellipse en botones.
6. Usar squircle en elementos cuadrados.
7. Usar superellipse en cards.
8. Usar superellipse en inputs.
9. Usar superellipse en modales.
10. Mantener jerarquía de radios.
11. Mantener clipping y border sincronizados.
12. Evitar cápsulas salvo función semántica.
13. Evitar círculos salvo función semántica.
14. Usar tokens.
15. Mantener compatibilidad con Liquid Glass.
16. Animar dentro de la misma familia.
17. Validar accesibilidad.
18. Validar rendimiento.
19. Documentar excepciones.
20. No copiar geometría de otra app sin adaptación.

---

# 22. Anti-patrones

## 22.1 Todo con 20 px

Incorrecto.

La filosofía no significa uniformidad.

---

## 22.2 Todo squircle

Incorrecto.

Un avatar puede seguir siendo círculo.

---

## 22.3 Todo cápsula

Produce interfaz genérica.

---

## 22.4 Radios extremos

Un botón de 48 px con radio 24 es cápsula.

---

## 22.5 Diferentes radios por pantalla

Rompe identidad.

---

## 22.6 Shape mismatch

```text
clip: superellipse
border: rounded rectangle
```

Prohibido.

---

## 22.7 Material default

No usar componentes Material sin adaptación.

---

# 23. Tests

## 23.1 Unit tests

- token mapping;
- radius selection;
- nesting;
- shape selection;
- exceptions;
- responsive scaling.

---

## 23.2 Golden tests

- button sizes;
- cards;
- inputs;
- modals;
- navbar;
- Utility Deck;
- Liquid Glass;
- RTL;
- high contrast;
- text scale.

---

## 23.3 Visual diff

Tolerancia:

```yaml
pixel_diff:
  target: < 0.5%
  critical_components: < 0.2%
```

---

# 24. Rendimiento

## 24.1 Reglas

- preferir APIs nativas;
- evitar paths complejos por frame;
- cachear shapes;
- usar `RepaintBoundary`;
- no animar clipping innecesariamente;
- limitar blur;
- probar 60/120 Hz;
- medir en profile mode.

---

## 24.2 Fallback

Si el dispositivo no soporta el efecto:

- conservar superellipse;
- reducir blur;
- usar superficie sólida;
- mantener forma y jerarquía.

La geometría tiene prioridad sobre el efecto.

---

# 25. Criterios de aceptación

Una implementación cumple cuando:

- todos los botones rectangulares son superellipse;
- todos los elementos cuadrados son squircle;
- cards usan superellipse;
- inputs usan superellipse;
- navbar usa superellipse;
- Utility Deck usa superellipse;
- modales usan superellipse;
- radios provienen de tokens;
- la escala se centra en 20 px;
- nesting expresa jerarquía;
- clips y bordes coinciden;
- Liquid Glass respeta la curva;
- morphing conserva familia;
- círculos tienen justificación;
- cápsulas tienen justificación;
- Flutter usa APIs correctas;
- Figma usa smoothing consistente;
- tests visuales pasan;
- accesibilidad funciona;
- rendimiento cumple.

---

# 26. Criterios de rechazo

Rechazar si:

- existe `ClipRRect` en un componente Rolu sin excepción;
- existe `RoundedRectangleBorder` en un componente final;
- un botón estándar usa cápsula;
- cards usan radios arbitrarios;
- modal usa radio menor que sus cards;
- input cambia de forma al crecer;
- blur se corta con curva diferente;
- assets Rive ignoran el clip;
- Figma y Flutter no coinciden;
- existen valores de radio hardcoded;
- el diseño parece Material genérico;
- el sistema no conserva la filosofía Twenty Pixels.

---

# 27. Prompt operativo para agentes

```text
Actúa como custodio del Rolu Superellipse Geometry System.

Rolu utiliza superellipse como forma principal.
Todo botón rectangular debe usar RoundedSuperellipseBorder.
Todo elemento cuadrado debe ser squircle.
Cards, inputs, modales, navbar, Utility Deck y paneles deben usar superellipse.
No debes usar RoundedRectangleBorder o ClipRRect como solución final.
No debes usar cápsulas salvo que el significado sea temporal, binario o de estado.
No debes usar círculos salvo avatar, dial, moneda, indicador radial o acción explícitamente circular.

La escala oficial de radios es:
0, 6, 8, 12, 16, 20, 24, 28, 32, 40, 48.

20 px es el centro del sistema:
- botones estándar;
- inputs;
- tiles;
- cards compactas.

Debes:
1. identificar el componente;
2. identificar el tamaño;
3. seleccionar el token;
4. aplicar superellipse;
5. validar nesting;
6. validar clipping;
7. validar Liquid Glass;
8. validar animación;
9. validar accesibilidad;
10. generar tests.

Devuelve siempre:
- componente;
- forma;
- radio;
- exponente;
- token;
- jerarquía;
- Flutter code;
- riesgo;
- tests;
- excepción, si existe.
```

---

# 28. Formato de respuesta obligatorio

```yaml
geometry_decision:
  component:
  semantic_role:
  size_class:

  shape:
    family: superellipse
    subtype:
    exponent:
    radius:
    radius_token:

  hierarchy:
    parent_radius:
    child_radius:
    nesting_valid:

  implementation:
    flutter_shape:
    flutter_clip:
    figma_smoothing:
    css_fallback:

  liquid_glass:
    compatible:
    border_matches_clip:
    highlight_matches_curve:

  accessibility:
    touch_target:
    text_scale:
    high_contrast:

  performance:
    clip_cost:
    animated:
    fallback:

  exception:
    required:
    reason:

  compliance:
    tokenized:
    superellipse_first:
    tests_required:
```

---

# 29. Roadmap

## RSGS-001

Definir tokens.

## RSGS-002

Crear Flutter shape factory.

## RSGS-003

Migrar botones.

## RSGS-004

Migrar cards e inputs.

## RSGS-005

Migrar modales y sheets.

## RSGS-006

Migrar RASD y Utility Deck.

## RSGS-007

Integrar Figma.

## RSGS-008

Integrar Rive.

## RSGS-009

Crear lints.

## RSGS-010

Crear golden tests.

---

# 30. Definición final

```text
Rectángulo → Superellipse
Cuadrado → Squircle
Estado → Capsule
Identidad humana → Circle
Forma especial → Excepción documentada
```

La identidad geométrica de Rolu se construye mediante:

- continuidad;
- proporción;
- parametric curves;
- Twenty Pixels Radius;
- superellipse-first;
- jerarquía;
- consistencia;
- precisión.

> **Rolu no redondea rectángulos. Rolu diseña objetos continuos.**

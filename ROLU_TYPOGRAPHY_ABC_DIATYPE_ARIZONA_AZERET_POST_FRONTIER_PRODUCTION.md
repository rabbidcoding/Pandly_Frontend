---
name: rolu-typography-system
title: "Rolu Typography System — ABC Diatype + ABC Arizona + Azeret"
short_name: "RTS"
version: "1.0.0"
status: "Production Candidate"
date: "2026-07-23"
language: "es-419"
artifact_type: "AI design-and-coding skill"
product:
  name: "Rolu"
  category:
    - "Social"
    - "Roleplay"
    - "Messaging"
    - "Creator Platform"
style:
  canonical: "Soft Cyber-Cozy Bento"
  material: "Liquid Glass"
typography:
  primary_ui:
    family: "ABC Diatype"
    target_usage: "82–88%"
  editorial:
    family: "ABC Arizona"
    target_usage: "10–15%"
  cyber_accent:
    family: "Azeret"
    target_usage: "2–3%"
  open_source_fallback:
    family: "Azeret Mono"
technology:
  framework: "Flutter"
  localization:
    - "flutter_localizations"
    - "gen-l10n"
    - "ARB"
    - "intl"
platforms:
  - "Android"
  - "iOS"
  - "Web"
  - "Linux"
  - "macOS"
  - "Windows"
design_system_dependencies:
  - "Rolu Soft Cyber-Cozy Bento UI/UX System"
  - "Rolu Superellipse Geometry System"
  - "Red Panda Premium Color System"
  - "Rolu Global Localization System"
  - "Rolu Accessibility System"
owners:
  - "Brand"
  - "Product Design"
  - "Content Design"
  - "Localization"
  - "Flutter Engineering"
  - "Accessibility"
  - "Quality Engineering"
---

# ROLU TYPOGRAPHY SYSTEM

## ABC Diatype + ABC Arizona + Azeret

> **Propósito:** definir un sistema tipográfico original, reconocible, legible y escalable para Rolu que combine precisión de interfaz, calidez humana, narrativa editorial y una señal cyber sutil sin adoptar la estética genérica de aplicaciones AI/SaaS.

---

# 0. Contrato de la skill

## 0.1 Objetivo

Esta skill debe ser utilizada por:

- agentes de diseño;
- asistentes de código;
- equipos Flutter;
- diseñadores Figma;
- content designers;
- equipos de localización;
- motion designers;
- auditores visuales;
- equipos de accesibilidad;
- sistemas de QA;
- herramientas de lint;
- generadores de screens.

Su función es impedir que Rolu se degrade hacia:

- Inter en toda la interfaz;
- tipografías geométricas genéricas;
- títulos enormes sin jerarquía;
- peso Bold utilizado como única señal;
- demasiadas familias;
- mono en contenido normal;
- serif decorativa ilegible;
- tracking aleatorio;
- line-height inconsistente;
- fuentes sintetizadas por el motor;
- tamaños hardcoded;
- texto cortado por Bento o Liquid Glass;
- fallback inconsistente entre idiomas.

---

## 0.2 Tesis tipográfica

```text
ABC Diatype aporta humanidad funcional.
ABC Arizona aporta imaginación editorial.
Azeret aporta tecnología controlada.
```

---

## 0.3 Principio rector

> **La tipografía debe sentirse propia antes de llamar la atención sobre sí misma.**

Rolu no debe parecer:

- un template de startup;
- una dashboard de inteligencia artificial;
- un clon de Apple;
- una revista desconectada de la app;
- una terminal cyberpunk;
- una app infantil;
- una interfaz gamer;
- una colección de tendencias tipográficas.

---

## 0.4 Distribución canónica

```yaml
typographic_distribution:
  abc_diatype: 85%
  abc_arizona: 12%
  azeret: 3%
```

Rangos permitidos:

```yaml
distribution_ranges:
  abc_diatype: 82–88%
  abc_arizona: 10–15%
  azeret: 2–3%
```

Estos porcentajes representan presencia visible aproximada, no cantidad exacta de caracteres.

---

## 0.5 Resultado obligatorio

Una implementación conforme debe:

1. usar ABC Diatype como fuente principal de UI;
2. reservar ABC Arizona para contenido editorial y narrativo;
3. limitar Azeret a metadata y señales cyber;
4. definir fallbacks;
5. declarar pesos reales;
6. evitar síntesis artificial de bold o italic;
7. utilizar tokens tipográficos;
8. soportar Dynamic Type;
9. soportar RTL;
10. soportar expansión de traducción;
11. validar contraste;
12. mantener legibilidad sobre Liquid Glass;
13. incluir pruebas visuales;
14. tener estrategia de licencias;
15. no distribuir fuentes sin autorización.

---

# 1. Fundamento de las familias

## 1.1 ABC Diatype

ABC Diatype es la voz funcional principal de Rolu.

La foundry la describe como una grotesca cálida pero definida, orientada a texto y lectura en pantalla.

Su papel:

- navegación;
- chat;
- botones;
- campos;
- settings;
- perfiles;
- cards;
- labels;
- notificaciones;
- onboarding;
- contenido social;
- accessibility labels;
- textos de sistema.

### Sensación buscada

```text
precisa
humana
contemporánea
directa
no corporativa
no geométrica genérica
```

---

## 1.2 ABC Arizona

ABC Arizona es la voz editorial.

La familia reúne cinco expresiones dentro de un sistema continuo:

```text
Sans
Flare
Mix
Text
Serif
```

Su papel:

- títulos de mundos;
- lore;
- capítulos;
- biografías de personajes;
- citas;
- notas narrativas;
- historias;
- campañas;
- eventos;
- hero editorial;
- contenido largo selectivo.

### Sensación buscada

```text
imaginativa
literaria
variable
premium
fantástica
digital
```

---

## 1.3 Azeret

Azeret es el acento técnico y cyber.

Su carácter monolineal, altura de x elevada, alternates y referencias a interfaces, OCR y sistemas operativos permiten aportar tecnología sin recurrir a una fuente “sci-fi” obvia.

Su papel:

- resultados de dados;
- timers;
- storage;
- coordenadas;
- IDs visibles;
- metadata;
- actividad en vivo;
- estados técnicos;
- contadores;
- herramientas de roleplay;
- pequeñas etiquetas experimentales.

### Sensación buscada

```text
sistema
instrumento
futuro suave
precisión
retro-digital controlado
```

---

# 2. Política legal y de licencias

## 2.1 ABC Diatype y ABC Arizona

Estas familias requieren licencia comercial apropiada.

Política obligatoria:

- adquirir licencia antes de producción;
- confirmar que la licencia cubre apps;
- confirmar web si aplica;
- confirmar desktop si aplica;
- confirmar subcontractors;
- registrar titular;
- guardar factura y EULA;
- documentar alcance;
- revisar cambios de empresa;
- no redistribuir archivos;
- no subir archivos a repositorios públicos;
- no incluir fuentes en demos públicas no autorizadas.

La foundry Dinamo utiliza licencias perpetuas con pago único y precio relacionado con el tamaño de la compañía.

---

## 2.2 Azeret

La familia completa Azeret y la subfamilia monoespaciada pueden tener condiciones distintas según la fuente de adquisición.

Política:

- adquirir la variante comercial si se utiliza Azeret proporcional;
- usar Azeret Mono open source solo bajo la licencia correspondiente;
- conservar archivo de licencia;
- documentar atribución si la licencia lo requiere;
- verificar la licencia exacta del archivo descargado;
- no asumir que todo Azeret es gratuito;
- no sustituir archivos comerciales por copias de sitios no oficiales.

---

## 2.3 Repositorio

Estructura segura:

```text
assets/
└── fonts/
    ├── README_LICENSES.md
    ├── NOT_COMMITTED/
    └── licensed/
```

Para repositorio privado:

- revisar permisos;
- limitar acceso;
- no compartir mediante artifacts públicos;
- no adjuntar en documentación.

---

## 2.4 Regla de esta skill

> Esta skill define cómo usar las fuentes, pero no concede ni transfiere archivos ni derechos de fuente.

---

# 3. Arquitectura de roles

## 3.1 Tres voces

```yaml
voice_system:
  interface:
    family: ABC Diatype
  narrative:
    family: ABC Arizona
  instrument:
    family: Azeret
```

---

## 3.2 Regla de selección

```text
¿El texto ayuda a operar la app?
→ ABC Diatype

¿El texto construye mundo, personaje o narración?
→ ABC Arizona

¿El texto representa una medición, herramienta o estado técnico?
→ Azeret
```

---

## 3.3 Regla de seguridad

En caso de duda:

```text
usar ABC Diatype
```

Nunca utilizar Arizona o Azeret solo para “hacerlo más bonito”.

---

# 4. Roles tipográficos oficiales

## 4.1 Display

Uso:

- campañas;
- títulos de mundos;
- eventos;
- hero excepcional.

Fuente:

```text
ABC Arizona Flare / Mix
```

---

## 4.2 Headline

Uso:

- títulos principales de pantalla;
- títulos de módulos protagonistas.

Fuente:

```text
ABC Diatype
```

Arizona solo cuando el contexto sea editorial.

---

## 4.3 Title

Uso:

- cards;
- modales;
- secciones;
- nombres de perfiles.

Fuente:

```text
ABC Diatype
```

---

## 4.4 Body

Uso:

- mensajes;
- descripciones;
- instrucciones;
- settings;
- feeds.

Fuente:

```text
ABC Diatype
```

---

## 4.5 Label

Uso:

- botones;
- tabs;
- chips;
- inputs;
- navigation.

Fuente:

```text
ABC Diatype
```

---

## 4.6 Metadata

Uso:

- timestamps;
- counters;
- tags técnicos;
- viewer counts.

Fuente:

```text
ABC Diatype
```

Azeret solo cuando se requiera identidad de instrumento.

---

## 4.7 Lore Body

Uso:

- texto narrativo;
- biografía;
- historia de mundo.

Fuente:

```text
ABC Arizona Text
```

---

## 4.8 Lore Heading

Uso:

- capítulo;
- world heading;
- escena;
- evento.

Fuente:

```text
ABC Arizona Flare o Mix
```

---

## 4.9 Quote

Uso:

- diálogo destacado;
- cita de personaje;
- manifiesto.

Fuente:

```text
ABC Arizona Serif Italic
```

---

## 4.10 Instrument

Uso:

- dado;
- timer;
- almacenamiento;
- coordenadas;
- código visible;
- estadísticas compactas.

Fuente:

```text
Azeret
```

---

# 5. Escala tipográfica móvil

## 5.1 Tokens base

```yaml
mobile_type_scale:
  display_large:
    size: 48
    line_height: 52
  display_medium:
    size: 40
    line_height: 44
  display_small:
    size: 34
    line_height: 39

  headline_large:
    size: 32
    line_height: 38
  headline_medium:
    size: 28
    line_height: 34
  headline_small:
    size: 24
    line_height: 30

  title_large:
    size: 22
    line_height: 28
  title_medium:
    size: 18
    line_height: 24
  title_small:
    size: 16
    line_height: 22

  body_large:
    size: 17
    line_height: 24
  body_medium:
    size: 15
    line_height: 22
  body_small:
    size: 13
    line_height: 18

  label_large:
    size: 15
    line_height: 20
  label_medium:
    size: 13
    line_height: 18
  label_small:
    size: 11
    line_height: 16

  metadata:
    size: 12
    line_height: 16

  instrument:
    size: 12
    line_height: 16
```

---

## 5.2 Mínimos

No usar texto esencial por debajo de:

```text
12 logical pixels
```

Preferencia para body:

```text
15–17
```

---

## 5.3 Display en móvil

No usar `display_large` de forma rutinaria.

Máximo recomendado:

```text
1 elemento display por viewport
```

---

# 6. Escala tablet y desktop

## 6.1 Tablet

```yaml
tablet:
  display_large: 56/60
  display_medium: 46/52
  headline_large: 36/42
  title_large: 24/30
  body_large: 18/26
```

---

## 6.2 Desktop

```yaml
desktop:
  display_large: 64/68
  display_medium: 52/58
  headline_large: 40/46
  title_large: 26/32
  body_large: 18/28
```

---

## 6.3 Regla responsive

No escalar todos los roles proporcionalmente.

El body permanece estable.

Aumentar principalmente:

- display;
- headline;
- spacing;
- measure.

---

# 7. Pesos oficiales

## 7.1 ABC Diatype

```yaml
diatype_weights:
  regular: 400
  medium: 500
  semibold: 600
  bold: 700
```

Uso:

| Rol | Peso |
|---|---:|
| Body | 400 |
| Secondary text | 400 |
| Button | 500 |
| Navigation | 500 |
| Card title | 500 |
| Screen title | 500–600 |
| Display | 600–700 |
| Destructive emphasis | 500–600 |

---

## 7.2 ABC Arizona

```yaml
arizona_weights:
  lore_body: 400
  lore_heading: 500
  hero: 500–600
  quote: 400_italic
```

No usar Arizona Black como estilo general.

---

## 7.3 Azeret

```yaml
azeret_weights:
  metadata: 400
  instrument: 500
  emphasis: 600
```

No usar Azeret Bold en textos largos.

---

# 8. Tracking

## 8.1 ABC Diatype

```yaml
diatype_tracking:
  display: -0.02em
  headline: -0.015em
  title: -0.01em
  body: 0
  label: 0.005em
  all_caps: 0.06em
```

---

## 8.2 ABC Arizona

```yaml
arizona_tracking:
  flare_display: -0.02em
  mix_heading: -0.015em
  text_body: 0
  serif_quote: 0
```

---

## 8.3 Azeret

```yaml
azeret_tracking:
  metadata: 0.01em
  instrument: 0.02em
  all_caps: 0.07em
```

---

## 8.4 Regla

No usar tracking positivo extremo para simular tecnología.

---

# 9. Line height

## 9.1 UI

```yaml
ui_line_height_ratio:
  display: 1.05–1.15
  headline: 1.15–1.25
  title: 1.25–1.35
  body: 1.42–1.60
  label: 1.25–1.40
```

---

## 9.2 Editorial

```yaml
editorial_line_height_ratio:
  lore_heading: 1.10–1.25
  lore_body: 1.50–1.72
  quote: 1.35–1.55
```

---

## 9.3 Chat

```yaml
chat:
  font_size: 16
  line_height: 22–24
```

---

# 10. Measure

## 10.1 Lectura

```yaml
line_measure:
  ui_body: 35–65 characters
  editorial_body: 45–72 characters
  chat: constrained_by_bubble
```

---

## 10.2 Tablet

Lore puede usar dos columnas cuando:

- ancho suficiente;
- cada columna conserva measure;
- no rompe lectura;
- scrolling sigue natural.

---

# 11. ABC Arizona como eje editorial

## 11.1 Modos

```yaml
arizona_modes:
  sans:
    purpose: "editorial subtle"
  flare:
    purpose: "world titles and expressive headings"
  mix:
    purpose: "hybrid technology-fantasy"
  text:
    purpose: "longform lore"
  serif:
    purpose: "quotes and premium narrative"
```

---

## 11.2 Regla de transición

El cambio entre UI y lore puede seguir:

```text
Diatype
→ Arizona Sans
→ Arizona Mix
→ Arizona Flare/Text
→ Arizona Serif
```

Esto permite una transición narrativa gradual.

---

## 11.3 No mezclar todos los estilos

Una screen no debe usar las cinco expresiones.

Máximo recomendado:

```text
2 expresiones Arizona por pantalla
```

---

# 12. Azeret como acento

## 12.1 Usos aprobados

- `d20`;
- `00:42`;
- `1.0 TB`;
- `LIVE 245`;
- `X:24 Y:18`;
- `SESSION 08`;
- `PING 32 ms`;
- `LVL 12`;
- estadísticas;
- tools.

---

## 12.2 Usos prohibidos

- body;
- mensajes;
- navegación completa;
- términos legales;
- settings;
- lore;
- textos accesibles largos;
- títulos principales frecuentes.

---

## 12.3 Densidad

```yaml
azeret_density:
  normal_screen: 0–3%
  tools_screen: 3–8%
  cyber_event: 5–10%
```

---

# 13. OpenType y features

## 13.1 Features permitidas

Dependiendo de los archivos adquiridos:

- kerning;
- standard ligatures;
- contextual alternates;
- stylistic sets;
- tabular numerals;
- proportional numerals;
- oldstyle numerals para editorial;
- fractions;
- case-sensitive forms;
- localized forms.

---

## 13.2 Numerales

```yaml
numerals:
  ui:
    style: proportional
  counters:
    style: tabular
  timers:
    style: tabular
  financial:
    style: tabular
  lore:
    style: proportional_or_oldstyle
```

---

## 13.3 Flutter

Ejemplo:

```dart
const TextStyle(
  fontFeatures: [
    FontFeature.tabularFigures(),
  ],
)
```

---

## 13.4 Alternates

No activar alternates por moda.

Cada alternate debe:

- tener función;
- estar documentado;
- pasar QA;
- conservar legibilidad;
- soportar traducciones.

---

# 14. Sistema de numerales

## 14.1 Dados

```text
Azeret Medium
tabular numerals
size 24–40
```

---

## 14.2 Storage

```text
Azeret Regular/Medium
tabular numerals
```

---

## 14.3 Contadores sociales

Usar Diatype salvo cuando estén dentro de un instrumento.

---

## 14.4 Precios

Usar Diatype.

Azeret puede dificultar lectura emocional de compra.

---

# 15. Relación con Liquid Glass

## 15.1 Contraste

El texto debe mantenerse legible independientemente del fondo refractado.

No confiar solo en:

- blur;
- tint;
- rim;
- sombra.

---

## 15.2 Colores

```yaml
text_on_dark_glass:
  primary: Snow White
  secondary: Cool Silver
  tertiary: Muted Gray
```

---

## 15.3 Pesos sobre glass

Evitar 300 o Thin.

Preferencia:

```text
400–600
```

---

## 15.4 Sombra

No utilizar text shadow fuerte.

Solo corrección óptica tenue cuando:

- fondo es dinámico;
- contraste varía;
- no es posible solidificar glass.

---

## 15.5 Surface stabilization

Para texto crítico:

- elevar tint;
- usar scrim;
- reducir refracción;
- usar solid fallback;
- mantener color.

---

# 16. Relación con Bento

## 16.1 Jerarquía

Cada bloque debe contener:

- label opcional;
- title;
- supporting text;
- metadata;
- action.

No usar cinco tamaños dentro de una card pequeña.

---

## 16.2 Máximo por bloque

```yaml
bento_type_roles:
  small_block: 2
  medium_block: 3
  large_block: 4
```

---

## 16.3 Truncamiento

No truncar:

- acciones críticas;
- safety;
- pagos;
- títulos esenciales.

Se puede truncar:

- preview secundaria;
- username largo con estrategia;
- metadata no crítica.

---

# 17. Tipografía del Home

```yaml
home:
  screen_title:
    family: ABC Diatype
    role: headline_medium
    weight: 500

  hero_title:
    family: ABC Arizona
    mode: Mix_or_Flare
    role: display_small
    weight: 500

  section_title:
    family: ABC Diatype
    role: title_large
    weight: 500

  card_title:
    family: ABC Diatype
    role: title_small
    weight: 500

  card_body:
    family: ABC Diatype
    role: body_small
    weight: 400

  live_metadata:
    family: Azeret
    role: instrument
    weight: 500
```

---

# 18. Tipografía del chat

## 18.1 Mensajes

```yaml
chat_message:
  family: ABC Diatype
  size: 16
  line_height: 23
  weight: 400
```

---

## 18.2 Composer

```yaml
composer:
  family: ABC Diatype
  size: 16
  line_height: 22
  placeholder_weight: 400
```

---

## 18.3 Timestamp

```yaml
timestamp:
  family: ABC Diatype
  size: 11–12
  weight: 400
```

Azeret solo si se busca apariencia de sesión instrumental.

---

# 19. Tipografía roleplay

## 19.1 Narración

```text
ABC Arizona Text
```

## 19.2 Diálogo

```text
ABC Diatype
```

## 19.3 Acción

```text
ABC Arizona Text Italic
```

## 19.4 OOC

```text
ABC Diatype
```

## 19.5 Sistema

```text
Azeret
```

## 19.6 Resultado de dado

```text
Azeret Medium
```

No depender solo de familia; añadir labels y semántica.

---

# 20. Tipografía de perfiles

## 20.1 Perfil social

- nombre: Diatype Medium;
- handle: Diatype Regular;
- bio: Diatype Regular;
- metadata: Diatype;
- stats: Diatype o Azeret con moderación.

## 20.2 Perfil de personaje

- nombre: Arizona Mix/Flare;
- subtitle: Diatype;
- lore: Arizona Text;
- metadata: Azeret;
- acciones: Diatype.

---

# 21. Tipografía de mundos

- world name: Arizona Flare;
- genre: Diatype Medium;
- summary: Arizona Text o Diatype;
- active users: Azeret;
- buttons: Diatype;
- lore headings: Arizona Mix;
- rules: Diatype;
- chapter title: Arizona Serif/Flare.

---

# 22. Copy y punctuation

## 22.1 Sentence case

Preferir:

```text
Sentence case
```

Evitar Title Case generalizado.

---

## 22.2 All caps

Solo para:

- estados técnicos;
- live;
- instrumentos;
- short labels.

Máximo:

```text
12 caracteres preferidos
```

---

## 22.3 Ellipsis

Usar carácter:

```text
…
```

No tres puntos separados.

---

## 22.4 Comillas

Usar comillas localizadas según idioma.

---

## 22.5 Guiones

Diferenciar:

- hyphen;
- en dash;
- em dash;
- minus.

---

# 23. Internacionalización

## 23.1 Expansión

Diseñar para:

```text
+35% de longitud
```

Alemán puede requerir más.

---

## 23.2 Scripts no cubiertos

Diatype, Arizona y Azeret pueden no cubrir todos los scripts futuros.

Por tanto, definir fallbacks:

```yaml
fallbacks:
  arabic:
    ui: "approved Arabic UI family"
    editorial: "approved Arabic editorial family"
    instrument: "approved Arabic mono family"

  cjk:
    ui: "approved CJK sans"
    editorial: "approved CJK serif"
    instrument: "approved CJK mono"

  devanagari:
    ui: "approved Devanagari sans"
    editorial: "approved Devanagari serif"
```

---

## 23.3 Matching

El fallback debe aproximar:

- x-height;
- weight;
- width;
- contrast;
- roundness;
- density;
- tone.

---

## 23.4 No mezclar por disponibilidad del sistema

No aceptar cualquier fallback del dispositivo como identidad final.

---

# 24. RTL

## 24.1 Tipografía

Validar:

- shaping;
- joining;
- punctuation;
- numerals;
- bidi;
- line breaking;
- diacritics.

---

## 24.2 Arizona

No utilizar Arizona para scripts no cubiertos mediante faux styling.

Crear equivalente editorial aprobado.

---

# 25. Accesibilidad

## 25.1 Dynamic Type

Probar:

```text
100%
130%
160%
200%
```

---

## 25.2 Reflow

Al aumentar texto:

- cards crecen;
- filas cambian a columnas;
- buttons permiten multiline cuando sea necesario;
- no reducir fuente automáticamente;
- no ocultar copy crítico.

---

## 25.3 Pesos

No usar Light para información esencial.

---

## 25.4 Dyslexia

No prometer que una fuente “cura” dislexia.

Mejorar mediante:

- line-height;
- measure;
- spacing;
- jerarquía;
- tamaño;
- contraste;
- copy claro.

---

## 25.5 Screen readers

El aspecto visual no sustituye semantics.

---

# 26. Tipografía y color

## 26.1 Primary

```text
Snow White #F5F7FA
```

## 26.2 Secondary

```text
Cool Silver #A9B0BC
```

## 26.3 Tertiary

```text
Muted Gray #7D8592
```

## 26.4 Accent text

Ember no debe usarse para párrafos.

---

# 27. Tipografía y motion

## 27.1 Animaciones permitidas

- weight transition;
- opacity;
- position;
- scale sutil;
- Arizona expression transition;
- variable axis transition;
- tracking sutil;
- count interpolation.

---

## 27.2 Prohibido

- wobble en body;
- glitch;
- blur permanente;
- letter-by-letter en textos críticos;
- cambio de familia durante lectura;
- tracking extremo.

---

## 27.3 Duración

```yaml
type_motion:
  micro: 120–180ms
  state_change: 180–260ms
  editorial_transition: 280–420ms
```

---

# 28. Variable fonts

## 28.1 Uso

Variable fonts pueden reducir archivos y permitir ejes continuos, pero deben probarse en Flutter y plataformas objetivo.

---

## 28.2 Política

Antes de usar:

- comprobar soporte;
- verificar axes;
- comparar render;
- medir tamaño;
- medir startup;
- validar Web;
- validar desktop;
- validar hinting;
- comprobar licencias.

---

## 28.3 Fallback static

Mantener archivos static cuando:

- variable rendering falla;
- plataforma muestra inconsistencias;
- QA requiere pesos exactos;
- licencia lo exige.

---

# 29. Assets y estructura

```text
assets/
└── fonts/
    ├── diatype/
    │   ├── Diatype-Regular.otf
    │   ├── Diatype-Medium.otf
    │   ├── Diatype-Semibold.otf
    │   └── Diatype-Bold.otf
    ├── arizona/
    │   ├── Arizona-Text-Regular.otf
    │   ├── Arizona-Flare-Medium.otf
    │   ├── Arizona-Mix-Medium.otf
    │   └── Arizona-Serif-Italic.otf
    ├── azeret/
    │   ├── Azeret-Regular.otf
    │   ├── Azeret-Medium.otf
    │   └── Azeret-Semibold.otf
    └── LICENSES/
        ├── README.md
        └── license-records.txt
```

Los nombres son ejemplos; deben coincidir con los archivos licenciados reales.

---

# 30. Flutter pubspec

```yaml
flutter:
  fonts:
    - family: RoluDiatype
      fonts:
        - asset: assets/fonts/diatype/Diatype-Regular.otf
          weight: 400
        - asset: assets/fonts/diatype/Diatype-Medium.otf
          weight: 500
        - asset: assets/fonts/diatype/Diatype-Semibold.otf
          weight: 600
        - asset: assets/fonts/diatype/Diatype-Bold.otf
          weight: 700

    - family: RoluArizonaText
      fonts:
        - asset: assets/fonts/arizona/Arizona-Text-Regular.otf
          weight: 400

    - family: RoluArizonaFlare
      fonts:
        - asset: assets/fonts/arizona/Arizona-Flare-Medium.otf
          weight: 500

    - family: RoluArizonaMix
      fonts:
        - asset: assets/fonts/arizona/Arizona-Mix-Medium.otf
          weight: 500

    - family: RoluArizonaSerif
      fonts:
        - asset: assets/fonts/arizona/Arizona-Serif-Italic.otf
          weight: 400
          style: italic

    - family: RoluAzeret
      fonts:
        - asset: assets/fonts/azeret/Azeret-Regular.otf
          weight: 400
        - asset: assets/fonts/azeret/Azeret-Medium.otf
          weight: 500
        - asset: assets/fonts/azeret/Azeret-Semibold.otf
          weight: 600
```

---

# 31. Regla Flutter crítica

Flutter no debe sintetizar pesos o italics.

Cada peso utilizado debe:

- existir;
- estar declarado;
- tener archivo correcto;
- pasar comparación visual.

---

# 32. Tokens Dart

```dart
abstract final class RoluFontFamilies {
  RoluFontFamilies._();

  static const String ui = 'RoluDiatype';
  static const String editorialText = 'RoluArizonaText';
  static const String editorialFlare = 'RoluArizonaFlare';
  static const String editorialMix = 'RoluArizonaMix';
  static const String editorialSerif = 'RoluArizonaSerif';
  static const String cyber = 'RoluAzeret';
}
```

---

# 33. TextTheme Flutter

```dart
import 'package:flutter/material.dart';

abstract final class RoluTypography {
  RoluTypography._();

  static const TextStyle displayLarge = TextStyle(
    fontFamily: RoluFontFamilies.editorialFlare,
    fontSize: 48,
    height: 52 / 48,
    fontWeight: FontWeight.w500,
    letterSpacing: -0.96,
  );

  static const TextStyle headlineLarge = TextStyle(
    fontFamily: RoluFontFamilies.ui,
    fontSize: 32,
    height: 38 / 32,
    fontWeight: FontWeight.w600,
    letterSpacing: -0.48,
  );

  static const TextStyle titleLarge = TextStyle(
    fontFamily: RoluFontFamilies.ui,
    fontSize: 22,
    height: 28 / 22,
    fontWeight: FontWeight.w500,
    letterSpacing: -0.22,
  );

  static const TextStyle bodyLarge = TextStyle(
    fontFamily: RoluFontFamilies.ui,
    fontSize: 17,
    height: 24 / 17,
    fontWeight: FontWeight.w400,
  );

  static const TextStyle bodyMedium = TextStyle(
    fontFamily: RoluFontFamilies.ui,
    fontSize: 15,
    height: 22 / 15,
    fontWeight: FontWeight.w400,
  );

  static const TextStyle labelLarge = TextStyle(
    fontFamily: RoluFontFamilies.ui,
    fontSize: 15,
    height: 20 / 15,
    fontWeight: FontWeight.w500,
    letterSpacing: 0.075,
  );

  static const TextStyle loreBody = TextStyle(
    fontFamily: RoluFontFamilies.editorialText,
    fontSize: 17,
    height: 27 / 17,
    fontWeight: FontWeight.w400,
  );

  static const TextStyle instrument = TextStyle(
    fontFamily: RoluFontFamilies.cyber,
    fontSize: 12,
    height: 16 / 12,
    fontWeight: FontWeight.w500,
    letterSpacing: 0.24,
    fontFeatures: [
      FontFeature.tabularFigures(),
    ],
  );
}
```

---

# 34. ThemeData

```dart
ThemeData(
  fontFamily: RoluFontFamilies.ui,
  textTheme: const TextTheme(
    displayLarge: RoluTypography.displayLarge,
    headlineLarge: RoluTypography.headlineLarge,
    titleLarge: RoluTypography.titleLarge,
    bodyLarge: RoluTypography.bodyLarge,
    bodyMedium: RoluTypography.bodyMedium,
    labelLarge: RoluTypography.labelLarge,
  ),
)
```

---

# 35. Component tokens

## 35.1 Button

```yaml
button:
  family: ABC Diatype
  size: 15
  line_height: 20
  weight: 500
```

## 35.2 Navigation

```yaml
navigation:
  family: ABC Diatype
  size: 11–12
  line_height: 16
  weight: 500
```

## 35.3 Input

```yaml
input:
  family: ABC Diatype
  size: 16
  line_height: 22
  weight: 400
```

## 35.4 Modal

```yaml
modal_title:
  family: ABC Diatype
  size: 22
  weight: 500
```

## 35.5 Toast

```yaml
toast:
  family: ABC Diatype
  size: 14
  line_height: 20
```

---

# 36. Figma

## 36.1 Pages

```text
00 Typography Foundations
01 ABC Diatype
02 ABC Arizona
03 Azeret
04 Roles
05 Components
06 Editorial
07 Localization
08 Accessibility
09 Deprecated
```

---

## 36.2 Text styles

```text
Display/Large
Display/Medium
Display/Small
Headline/Large
Headline/Medium
Headline/Small
Title/Large
Title/Medium
Title/Small
Body/Large
Body/Medium
Body/Small
Label/Large
Label/Medium
Label/Small
Editorial/Heading
Editorial/Body
Editorial/Quote
Cyber/Instrument
Cyber/Metadata
```

---

## 36.3 Naming

No nombrar:

```text
H1
H2
H3
```

como único sistema.

Los roles deben expresar uso.

---

# 37. Web y CSS

```css
:root {
  --font-ui: "ABC Diatype", sans-serif;
  --font-editorial-text: "ABC Arizona Text", serif;
  --font-editorial-display: "ABC Arizona Flare", serif;
  --font-cyber: "Azeret", monospace;
}
```

Para web:

- usar formatos permitidos por licencia;
- subset solo si está autorizado;
- configurar `font-display`;
- evitar layout shift;
- precargar solo archivos críticos;
- no descargar pesos no usados.

---

# 38. Fallback stacks

```yaml
fallback_stack:
  ui:
    - RoluDiatype
    - system-ui
    - sans-serif

  editorial:
    - RoluArizonaText
    - ui-serif
    - Georgia
    - serif

  cyber:
    - RoluAzeret
    - ui-monospace
    - monospace
```

En Flutter, configurar `fontFamilyFallback` por script cuando corresponda.

---

# 39. Performance

## 39.1 Presupuesto

Objetivo inicial:

```yaml
font_assets:
  preferred_compressed_total: "< 2.5 MB"
  review_threshold: "3.5 MB"
```

Depende de licencias, formatos y glyph coverage.

---

## 39.2 Minimizar

- pesos;
- estilos;
- duplicados;
- files no usados;
- fonts completas para un solo label;
- múltiples mono.

---

## 39.3 No sacrificar

No subsetear caracteres requeridos por idiomas iniciales.

---

# 40. Preload

Precargar:

- Diatype Regular;
- Diatype Medium.

Cargar editorial cuando:

- se abre mundo;
- se abre lore;
- se muestra hero.

Azeret puede cargarse junto con herramientas.

La viabilidad depende de plataforma y bundle.

---

# 41. Testing

## 41.1 Unit

- mapping de roles;
- pesos;
- fallbacks;
- locale selection;
- numeral features;
- token integrity.

## 41.2 Widget

- button;
- input;
- chat;
- profile;
- world;
- lore;
- timer;
- dice result;
- navigation;
- Utility Deck.

## 41.3 Golden

Locales:

```text
en
es
es_MX
pt_BR
de
fr
pseudo
pseudo_RTL
```

Escalas:

```text
100%
130%
160%
200%
```

---

# 42. Visual QA strings

Usar:

```text
Hamburgefontsiv
Rolu
Mundos que respiran
Quick brown fox
ÁÉÍÓÚÑÜ
0123456789
@username #roleplay
d4 d6 d8 d10 d12 d20 d100
00:42
1.0 TB
```

---

# 43. Métricas de QA

```yaml
typography_kpis:
  hardcoded_text_styles: 0
  synthesized_weights: 0
  synthesized_italics: 0
  missing_glyphs: 0
  critical_text_truncations: 0
  license_violations: 0
  contrast_failures: 0
  overflow_at_200_percent: 0
```

---

# 44. Auditoría automática

```text
RTS001 — TextStyle uses an unapproved font family.
RTS002 — Font size is hardcoded outside tokens.
RTS003 — Weight is not declared in pubspec.
RTS004 — Synthetic bold or italic may be occurring.
RTS005 — Azeret exceeds its density budget.
RTS006 — ABC Arizona is used for operational UI.
RTS007 — ABC Diatype is missing from a primary UI role.
RTS008 — Text contrast depends on Liquid Glass refraction.
RTS009 — Critical text truncates.
RTS010 — Line height violates role range.
RTS011 — Letter spacing is arbitrary.
RTS012 — All-caps label is too long.
RTS013 — Fallback stack is undefined.
RTS014 — Script coverage is incomplete.
RTS015 — Font file lacks recorded license.
RTS016 — Font asset is committed to a public repository.
RTS017 — Dynamic Type test is missing.
RTS018 — Pseudo-localization test is missing.
RTS019 — Numerals require tabular figures.
RTS020 — More than three families appear without exception.
```

---

# 45. Anti-patrones

## 45.1 Inter fallback visible como producto

No debe convertirse en la identidad principal.

## 45.2 Arizona en todo

Destruye la distinción narrativa.

## 45.3 Azeret en navegación

Convierte la app en interfaz técnica.

## 45.4 Bold como jerarquía

Usar tamaño, espacio y posición.

## 45.5 Display enorme

No imitar landing pages dentro de la app.

## 45.6 Tracking cyber

No espaciar letras excesivamente.

## 45.7 Faux italic

Prohibido.

## 45.8 Texto sobre glass inestable

Prohibido.

---

# 46. Excepciones

Una excepción debe documentar:

```yaml
typography_exception:
  screen:
  component:
  requested_family:
  reason:
  duration:
  owner:
  accessibility_review:
  localization_review:
  approved:
```

---

# 47. Definition of Done

```yaml
licensing:
  diatype: approved
  arizona: approved
  azeret: approved
  records: stored

assets:
  weights: declared
  styles: declared
  no_synthesis: pass

system:
  tokens: pass
  flutter_theme: pass
  figma_styles: pass
  fallback: pass

roles:
  ui: Diatype
  editorial: Arizona
  cyber: Azeret

accessibility:
  text_scale_200: pass
  contrast: pass
  screen_reader: pass
  rtl: pass

localization:
  initial_locales: pass
  missing_glyphs: 0
  expansion: pass

quality:
  golden: pass
  performance: pass
  license_audit: pass
```

---

# 48. Criterios de aceptación

Una implementación cumple cuando:

1. Diatype domina la UI;
2. Arizona tiene propósito narrativo;
3. Azeret permanece sutil;
4. los archivos están licenciados;
5. pesos reales están declarados;
6. no existe síntesis;
7. roles usan tokens;
8. text scale funciona;
9. traducciones expanden;
10. RTL funciona;
11. no hay glyphs faltantes;
12. glass conserva legibilidad;
13. Bento no trunca;
14. numerales usan features adecuadas;
15. Figma y Flutter coinciden;
16. tests pasan;
17. bundle está medido;
18. no se publican fuentes;
19. no parece AI SaaS;
20. se reconoce como Rolu.

---

# 49. Criterios de rechazo

Rechazar si:

- Inter sustituye a Diatype sin flag;
- Arizona se usa en botones;
- Azeret se usa en body;
- se distribuyen fuentes sin licencia;
- faltan italics reales;
- se simula Bold;
- hay cuatro o más familias visibles;
- el texto depende de glow;
- se corta alemán;
- falla a 200%;
- no existe fallback de script;
- el lore parece UI genérica;
- el cyber parece terminal;
- no hay golden tests;
- no se puede rastrear la licencia.

---

# 50. Prompt operativo para IA

```text
Actúa como custodio del Rolu Typography System.

Sistema canónico:
- ABC Diatype para 82–88% de la interfaz.
- ABC Arizona para 10–15% editorial y roleplay.
- Azeret para 2–3% de metadata e instrumentos.

Reglas:
1. Todo texto operacional usa ABC Diatype.
2. Lore, mundos, capítulos y citas pueden usar ABC Arizona.
3. Dados, timers, storage y metadata técnica pueden usar Azeret.
4. No uses Arizona para botones, settings o chat normal.
5. No uses Azeret para párrafos.
6. Usa tokens de tamaño, peso, line-height y tracking.
7. No sintetices bold o italic.
8. Declara pesos reales en pubspec.yaml.
9. Verifica licencias.
10. No distribuyas archivos de fuentes.
11. Soporta Dynamic Type hasta 200%.
12. Soporta traducción, expansión y RTL.
13. Estabiliza fondos Liquid Glass detrás del texto crítico.
14. Usa tabular figures para timers y contadores.
15. Añade tests y auditoría.

Devuelve:
- rol;
- familia;
- estilo;
- peso;
- tamaño;
- line-height;
- tracking;
- OpenType features;
- color;
- fallback;
- comportamiento responsive;
- comportamiento localizado;
- accessibility;
- Flutter code;
- Figma token;
- tests;
- riesgo de licencia.
```

---

# 51. Formato de salida obligatorio

```yaml
typography_decision:
  component:
  semantic_role:
  content_type:
  locale:

  family:
    canonical:
    style:
    fallback:

  metrics:
    size:
    line_height:
    weight:
    letter_spacing:
    max_lines:
    measure:

  features:
    tabular_figures:
    ligatures:
    stylistic_set:
    italics:

  surface:
    background:
    glass_tier:
    text_color:
    contrast_stabilization:

  responsive:
    mobile:
    tablet:
    desktop:
    text_scale_200:

  localization:
    expansion_checked:
    rtl_checked:
    glyph_coverage_checked:

  implementation:
    flutter_token:
    figma_style:
    pubspec_weight_declared:

  license:
    asset_authorized:
    record_location:

  quality:
    golden_test:
    overflow_test:
    accessibility_test:

  compliance:
    status:
    violations:
```

---

# 52. Roadmap

## RTS-001 — Licensing

- cotizar;
- adquirir;
- registrar;
- auditar.

## RTS-002 — Asset set

- seleccionar pesos;
- seleccionar Arizona modes;
- seleccionar Azeret.

## RTS-003 — Flutter integration

- pubspec;
- family constants;
- TextTheme;
- fallbacks.

## RTS-004 — Figma

- text styles;
- variables;
- documentation.

## RTS-005 — UI migration

- buttons;
- navigation;
- inputs;
- chat;
- profiles.

## RTS-006 — Editorial

- worlds;
- characters;
- lore;
- chapters.

## RTS-007 — Cyber layer

- tools;
- timers;
- storage;
- dice.

## RTS-008 — Localization

- glyph coverage;
- fallback scripts;
- RTL.

## RTS-009 — Accessibility

- Dynamic Type;
- contrast;
- reflow.

## RTS-010 — Production

- golden;
- performance;
- license audit;
- rollout.

---

# 53. Referencias oficiales

- ABC Diatype:
  https://abcdinamo.com/typefaces/diatype

- ABC Arizona:
  https://abcdinamo.com/typefaces/arizona

- Dinamo licensing:
  https://abcdinamo.com/licenses

- Azeret:
  https://displaay.net/typeface/azeret

- Azeret open-source repository:
  https://github.com/displaay/Azeret

- Flutter custom fonts:
  https://docs.flutter.dev/cookbook/design/fonts

---

# 54. Decisión final

> **Rolu utilizará ABC Diatype como voz humana de interfaz, ABC Arizona como sistema narrativo y Azeret como instrumento cyber.**

La jerarquía final:

```text
Operar → Diatype
Imaginar → Arizona
Medir → Azeret
```

La regla de identidad:

```text
La UI habla con claridad.
El mundo habla con carácter.
Las herramientas hablan con precisión.
```

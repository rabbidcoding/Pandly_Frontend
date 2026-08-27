---
name: rolu-adaptive-superellipse-dock
title: "Rolu Adaptive Superellipse Dock — Post-Frontier Production Specification"
short_name: "RASD"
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
    - "Creator platform"
scope:
  primary:
    - "Bottom navigation"
    - "Contextual text composer"
    - "Liquid morph transition"
    - "Keyboard and safe-area coordination"
    - "Flutter implementation"
  integration:
    - "Liquid Utility Deck"
    - "Rive microinteractions"
    - "Red Panda Premium Color System"
design_direction:
  - "Premium Gen Z"
  - "Apple-inspired restraint"
  - "Liquid Glass"
  - "Continuous superellipse"
  - "Content-first"
  - "Accessible by default"
platforms:
  - "iOS"
  - "Android"
  - "Tablet"
  - "Foldable"
implementation_target:
  framework: "Flutter"
  renderer: "Impeller-preferred"
  minimum_refresh_target_hz: 60
  enhanced_refresh_target_hz: 120
owners:
  - "Product Design"
  - "Design Systems"
  - "Mobile Engineering"
  - "Accessibility"
  - "Quality Engineering"
  - "Performance Engineering"
---

# ROLU ADAPTIVE SUPERELLIPSE DOCK

## Especificación Post-Frontier Production para navegación contextual y escritura

> **Definición:** RASD es un único objeto funcional flotante que actúa como barra de navegación en contextos de exploración y se transforma, sin ser reemplazado, en una barra de escritura cuando la intención primaria del usuario cambia a conversar, responder, comentar o interpretar un rol.

```text
NAVIGATION DOCK
        ⇅
TRANSITIONING MATERIAL
        ⇅
COMPOSER DOCK
        ⇅
EXPANDED COMPOSER
        ⇅
UTILITY-DECK ANCHOR
```

RASD no es una tab bar con un `TextField` añadido.  
RASD no es un input que aparece encima de la navegación.  
RASD no es una animación decorativa entre dos widgets independientes.

RASD es una **carcasa superellipse persistente**, una **máquina de estados contextual** y un **sistema de continuidad espacial**.

---

# 0. Contrato de esta skill

## 0.1 Propósito

Esta skill debe permitir que una IA de diseño, una IA de código o un equipo humano:

- diseñe el componente completo;
- implemente el componente en Flutter;
- tome decisiones coherentes sobre geometría y movimiento;
- mantenga continuidad entre navegación y escritura;
- evite duplicación de superficies;
- coordine correctamente el teclado;
- integre el botón `+` con el Liquid Utility Deck;
- implemente fallbacks para dispositivos de menor potencia;
- valide accesibilidad;
- mida rendimiento;
- instrumente telemetría;
- construya pruebas automatizadas;
- evite patrones que degraden la experiencia;
- entregue una implementación auditable y lista para producción.

## 0.2 Alcance

Incluye:

- silueta externa;
- geometría responsiva;
- layout interno;
- navegación;
- compositor de texto;
- morphing;
- multiline;
- estados de foco;
- teclado;
- safe areas;
- gestos;
- haptics;
- colores;
- Liquid Glass;
- iconografía contextual;
- accesibilidad;
- RTL;
- localización;
- rendimiento;
- arquitectura Flutter;
- contratos tipados;
- pruebas;
- observabilidad;
- rollout;
- KPIs.

## 0.3 Fuera de alcance

No define en profundidad:

- arquitectura interna completa del Liquid Utility Deck;
- catálogo de stickers;
- selector de imágenes;
- reproductor musical;
- motor de dados;
- animaciones Rive particulares;
- backend de mensajería;
- protocolo de entrega de mensajes;
- moderación;
- cifrado;
- almacenamiento de drafts;
- diseño completo de pantallas.

Esos sistemas se conectan con RASD mediante contratos definidos aquí.

## 0.4 Principio rector

> **La forma permanece; la intención cambia.**

La navegación y la escritura deben sentirse como dos estados del mismo objeto.

---

# 1. Tesis de producto

## 1.1 Problema convencional

En una app social o de roleplay es común mostrar simultáneamente:

- una barra de navegación inferior;
- una barra de escritura por encima;
- el teclado cuando el usuario escribe;
- un panel de adjuntos separado;
- overlays adicionales;
- barras de acciones contextuales.

Esto crea:

- acumulación vertical;
- reducción del contenido visible;
- demasiadas capas;
- pérdida de foco;
- duplicidad funcional;
- mayor carga cognitiva;
- sensación de interfaz ensamblada por partes;
- movimientos independientes que no comunican intención.

## 1.2 Solución RASD

RASD elimina la coexistencia innecesaria entre navbar y composer.

Cuando la escritura se vuelve primaria:

```text
NAVBAR visible
    ↓
contexto exige escritura
    ↓
el mismo dock reorganiza su contenido
    ↓
COMPOSER visible
```

El espacio vertical ocupado permanece casi constante en el estado de una línea.

## 1.3 Valor diferencial

RASD debe convertirse en una firma reconocible de Rolu:

- reduce ruido;
- aumenta continuidad;
- refuerza la identidad de Liquid Glass;
- hace que la interfaz parezca consciente del contexto;
- integra social y roleplay en una sola gramática;
- aprovecha el espacio de pantallas móviles;
- crea una transición memorable;
- evita imitar directamente barras de mensajería convencionales.

## 1.4 Principio “Steve Jobs / Apple-inspired”

La referencia no significa copiar una interfaz.

Significa:

- eliminar elementos redundantes;
- convertir estructura en experiencia;
- usar una sola forma con múltiples intenciones;
- mantener una jerarquía clara;
- reducir decisiones visibles;
- usar movimiento para explicar causalidad;
- hacer que la tecnología desaparezca detrás de una interacción evidente.

---

# 2. Nombre y taxonomía

## 2.1 Nombre oficial

### Rolu Adaptive Superellipse Dock

## 2.2 Acrónimo

```text
RASD
```

## 2.3 Nombres de estados

| ID | Nombre |
|---|---|
| `navigation` | Navigation Dock |
| `navigationCompact` | Compact Navigation Dock |
| `toComposer` | Navigation-to-Composer Transition |
| `composerIdle` | Composer Idle |
| `composerFocused` | Composer Focused |
| `composerTyping` | Composer Typing |
| `composerMultiline` | Multiline Composer |
| `composerSending` | Sending Composer |
| `composerRecording` | Voice Recording Composer |
| `utilityOpening` | Utility Deck Opening |
| `utilityOpen` | Utility Deck Open |
| `utilityClosing` | Utility Deck Closing |
| `toNavigation` | Composer-to-Navigation Transition |
| `suspended` | Suspended |
| `disabled` | Disabled |
| `degraded` | Degraded Rendering |

---

# 3. Elección geométrica

## 3.1 Forma oficial

La forma oficial es una:

> **superellipse continua, baja, ancha, flotante y visualmente estable.**

No debe utilizarse una cápsula perfecta.

## 3.2 Razones

La superellipse:

- conserva laterales perceptiblemente rectos;
- ofrece esquinas continuas;
- puede crecer verticalmente sin parecer una píldora inflada;
- mantiene coherencia entre 64 y 116 px de altura;
- soporta una lectura premium;
- permite una transformación estable;
- evita el aspecto genérico de un buscador;
- se alinea con el lenguaje visual de superficies continuas.

Flutter ofrece `RoundedSuperellipseBorder` y `ClipRSuperellipse` para representar esta familia geométrica con transiciones más suaves entre lados y esquinas que un rectángulo redondeado tradicional.

## 3.3 Anatomía

```text
                         ancho total
      ←────────────────────────────────────→

      ╭────────────────────────────────────╮  ↑
      │                                    │  │ altura
      ╰────────────────────────────────────╯  ↓
        ↑                                ↑
     esquina                         esquina
     continua                        continua
```

Elementos:

1. carcasa exterior;
2. borde óptico;
3. capa glass;
4. tinta interior;
5. highlight especular;
6. contenido;
7. lentes contextuales;
8. área táctil invisible;
9. sombra o separación del contenido;
10. anclaje inferior.

---

# 4. Tokens geométricos oficiales

```yaml
rasd:
  geometry:
    compact:
      height: 56
      radius: 24
    standard:
      height: 64
      radius: 27
    comfortable:
      height: 68
      radius: 28
    multiline:
      min_height: 64
      preferred_height: 88
      max_height: 116
      min_radius: 27
      max_radius: 32

    margins:
      phone_horizontal: 16
      phone_bottom: 10
      compact_phone_horizontal: 12
      tablet_horizontal_max: 32
      keyboard_gap: 8

    width:
      min_phone: 296
      preferred_phone: "screenWidth - 32"
      max_phone: 420
      preferred_tablet: 440
      max_tablet: 520

    content:
      horizontal_padding: 12
      vertical_padding: 8
      item_gap: 8
      icon_visual_size: 22
      icon_min: 20
      icon_max: 24
      touch_target_min: 44
      touch_target_preferred: 48
      nav_slot_preferred: 52
```

---

# 5. Regla de radio

## 5.1 Estado de una línea

```text
radius ≈ height × 0.42
```

Para 64 px:

```text
64 × 0.42 = 26.88 ≈ 27 px
```

## 5.2 Estado multilínea

Después de 72 px, el radio no debe seguir creciendo linealmente.

Función recomendada:

```text
r(h) =
  0.42h                         para h ≤ 68
  28 + 0.08(h - 68)            para 68 < h ≤ 116
```

Valores aproximados:

| Altura | Radio |
|---:|---:|
| 56 | 24 |
| 60 | 25 |
| 64 | 27 |
| 68 | 28 |
| 72 | 28.3 |
| 88 | 29.6 |
| 104 | 30.9 |
| 116 | 31.8 |

## 5.3 Restricción

Nunca usar:

```text
radius = height / 2
```

en el estado multilínea.

Eso convertiría el dock en una cápsula sobredimensionada.

---

# 6. Perfiles de pantalla

## 6.1 Teléfono compacto

Criterio orientativo:

```text
screenWidth < 360
```

Configuración:

```yaml
height: 56
horizontal_margin: 12
radius: 24
labels: hidden_by_default
nav_items_max: 5
touch_target: 44
```

## 6.2 Teléfono estándar

```text
360 ≤ screenWidth < 430
```

Configuración:

```yaml
height: 64
horizontal_margin: 16
radius: 27
touch_target: 48
nav_items_max: 5
```

## 6.3 Teléfono grande

```text
430 ≤ screenWidth < 600
```

Configuración:

```yaml
height: 64
width_max: 420
horizontal_alignment: center
radius: 27
```

El dock no debe estirarse indefinidamente.

## 6.4 Tablet

```text
screenWidth ≥ 600
```

Configuración sugerida:

```yaml
height: 68
width_preferred: 440
width_max: 520
radius: 28
```

La aplicación puede optar por:

- mantener RASD centrado abajo;
- convertir navegación primaria en lateral;
- reservar RASD para compositor contextual;
- utilizar RASD como dock flotante compacto.

La decisión debe depender de la arquitectura general de tablet.

## 6.5 Foldables

Debe contemplar:

- bisagras;
- zonas no utilizables;
- posturas;
- modo tabletop;
- contenido dividido;
- teclado flotante;
- cambio de tamaño en tiempo real.

RASD debe anclarse al área segura del pane activo, no necesariamente al ancho total del dispositivo.

---

# 7. Posicionamiento

## 7.1 Estado sin teclado

```text
bottom = safeAreaBottom + bottomMargin
```

## 7.2 Estado con teclado

```text
bottom = keyboardInset + keyboardGap
```

## 7.3 Reglas

- el dock debe acompañar al teclado;
- no debe saltar;
- no debe quedar oculto;
- no debe superponerse con el gesture indicator;
- debe conservar una separación visual;
- la animación debe coordinarse con la duración del IME cuando la plataforma lo permita;
- el contenido detrás debe ajustar su insets de forma estable.

---

# 8. Continuidad espacial

## 8.1 Invariante

El centro horizontal del dock debe permanecer fijo durante el morph.

```text
centerX_navigation = centerX_transition = centerX_composer
```

## 8.2 Anclaje vertical

El borde inferior debe permanecer fijo mientras el dock cambia entre:

- Navigation Dock;
- Composer de una línea;
- Composer multiline.

El crecimiento multiline debe ocurrir hacia arriba.

## 8.3 Excepciones

El borde inferior puede moverse cuando:

- aparece el teclado;
- cambia la safe area;
- rota el dispositivo;
- aparece una bisagra;
- entra Picture-in-Picture del sistema;
- el sistema muestra una barra inferior obligatoria;
- cambia el tamaño de ventana.

---

# 9. Máquina de estados

```mermaid
stateDiagram-v2
    [*] --> navigation

    navigation --> toComposer: enter writable context
    toComposer --> composerIdle: morph complete

    composerIdle --> composerFocused: request focus
    composerFocused --> composerTyping: text length > 0
    composerTyping --> composerMultiline: measured lines > 1
    composerMultiline --> composerTyping: lines return to 1

    composerIdle --> utilityOpening: tap plus
    composerFocused --> utilityOpening: tap plus
    composerTyping --> utilityOpening: tap plus
    utilityOpening --> utilityOpen: deck ready
    utilityOpen --> utilityClosing: dismiss
    utilityClosing --> composerIdle: no text / no focus
    utilityClosing --> composerFocused: restore focus

    composerTyping --> composerSending: send
    composerSending --> composerIdle: success
    composerSending --> composerTyping: failure

    composerIdle --> composerRecording: hold microphone
    composerRecording --> composerIdle: cancel
    composerRecording --> composerSending: submit recording

    composerIdle --> toNavigation: leave writable context
    composerFocused --> toNavigation: leave writable context
    composerTyping --> toNavigation: leave writable context
    toNavigation --> navigation: morph complete

    navigation --> suspended: app background
    composerIdle --> suspended: app background
    composerTyping --> suspended: app background
    suspended --> navigation: restore nav context
    suspended --> composerIdle: restore composer context
```

---

# 10. Contrato de transición contextual

## 10.1 Entrada a compositor

RASD se transforma si:

```yaml
writing_is_primary: true
writing_is_persistent: true
single_composer_expected: true
navigation_can_be_temporarily_suspended: true
```

## 10.2 Mantener navegación

RASD permanece en navegación si:

```yaml
writing_is_secondary: true
form_has_multiple_fields: true
screen_is_information_first: true
navigation_remains_primary: true
input_is_transient_search: true
```

## 10.3 Casos de compositor

Transformar en:

- chat privado;
- chat grupal;
- comentarios;
- reply de historia;
- roleplay room;
- interacción con personaje;
- sala social;
- respuesta comunitaria;
- creación rápida;
- reacción escrita;
- live room text channel.

## 10.4 Casos no compatibles

No transformar para:

- login;
- registro;
- edición de perfil extensa;
- checkout;
- formularios;
- búsqueda global;
- creación de publicación compleja;
- ajustes;
- reportes;
- ingreso de códigos;
- formularios con validación múltiple.

---

# 11. Navigation Dock

## 11.1 Número de destinos

Preferencia:

```text
4 o 5 destinos
```

Máximo:

```text
5
```

Si existen más:

- usar sección “Más”;
- usar navegación secundaria;
- reorganizar arquitectura;
- no reducir objetivos táctiles.

## 11.2 Orden recomendado

Ejemplo:

```text
Inicio — Explorar — Crear — Chat — Perfil
```

No es normativo; la jerarquía del producto decide.

## 11.3 Distribución

```text
╭────────────────────────────────────────╮
│ [52] [52] [52] [52] [52]              │
╰────────────────────────────────────────╯
```

La distribución debe ser equitativa.

## 11.4 Ítem seleccionado

El destino seleccionado puede usar:

- icono Red Panda Ember;
- lente de fondo Red Panda Ember al 10–14%;
- label Snow White o Cool Silver;
- cambio de peso o forma de icono;
- microescala;
- highlight óptico.

No utilizar simultáneamente todas las señales en máxima intensidad.

## 11.5 Etiquetas

Las etiquetas:

- deben permanecer si el ancho lo permite;
- pueden ocultarse en modo compacto;
- deben aparecer en accesibilidad;
- no deben saltar durante el cambio de selección;
- deben abreviarse solo con copy aprobado;
- no deben usar texto menor a límites legibles.

---

# 12. Composer Dock

## 12.1 Anatomía

```text
╭────────────────────────────────────────╮
│  +   [campo flexible]      mic / enviar │
╰────────────────────────────────────────╯
```

Elementos:

1. botón `+`;
2. área de escritura;
3. placeholder;
4. cursor;
5. micrófono;
6. enviar;
7. indicador de carga;
8. indicador de reply;
9. indicador de adjuntos;
10. región de dictado;
11. semántica accesible;
12. capa de foco.

## 12.2 No usar un input encapsulado adicional

Incorrecto:

```text
[ superellipse exterior [ cápsula input ] ]
```

Correcto:

```text
[ superellipse exterior: contenido integrado ]
```

El campo puede tener un cambio óptico interno, pero no una carcasa independiente completa.

## 12.3 Una línea

```yaml
height: 64
min_lines: 1
max_visible_lines: 1
radius: 27
```

## 12.4 Multilínea

```yaml
min_height: 64
max_height: 116
growth: upward
internal_scroll_after_max: true
preserve_bottom_anchor: true
```

## 12.5 Cálculo de altura

```text
contentHeight =
  textLineHeight × visibleLineCount
  + verticalTextPadding × 2

dockHeight =
  clamp(
    max(64, contentHeight),
    64,
    116
  )
```

## 12.6 Scroll interno

Después de alcanzar 116 px:

- la carcasa deja de crecer;
- el campo se vuelve scrollable;
- los controles laterales permanecen anclados;
- el cursor debe seguir visible;
- no debe mover el botón enviar;
- no debe desplazar el dock.

---

# 13. Transformación Navigation → Composer

## 13.1 Objetivo perceptual

El usuario debe percibir:

> “La navegación se reorganizó para permitir escribir.”

No:

> “Una barra desapareció y apareció otra.”

## 13.2 Duración

```yaml
total:
  minimum: 280ms
  preferred: 340ms
  maximum: 420ms
```

## 13.3 Fases

### Fase A — Preparación

```yaml
time: 0–60ms
actions:
  - freeze accidental repeated taps
  - capture selected destination geometry
  - preload composer text metrics
  - preserve semantics focus
```

### Fase B — Compresión de navegación

```yaml
time: 40–150ms
actions:
  - labels fade
  - icons scale 1.00 → 0.88
  - icons drift toward target anchors
  - non-reused icons fade
```

### Fase C — Lente expansiva

```yaml
time: 90–270ms
actions:
  - selected lens stretches horizontally
  - tint becomes composer inner field
  - border highlight redistributes
  - glass opacity increases slightly
```

### Fase D — Reasignación semántica

```yaml
time: 150–330ms
actions:
  - create icon morphs to plus
  - chat icon may seed microphone
  - profile/end icon may seed send region
  - placeholder fades in
  - cursor appears only after focus is valid
```

### Fase E — Estabilización

```yaml
time: 300–420ms
actions:
  - settle spring
  - enable text input
  - announce composer when needed
  - restore pointer interactions
```

## 13.4 Curvas

Curvas recomendadas:

```yaml
shell:
  curve: cubic-bezier(0.20, 0.80, 0.20, 1.00)
content_exit:
  curve: ease-in
content_enter:
  curve: ease-out
lens:
  curve: emphasized-decelerate
settle:
  spring:
    damping_ratio: 0.86
    stiffness: 420
```

Flutter debe utilizar equivalentes explícitos y verificables.

## 13.5 Conservación de volumen visual

La carcasa debe parecer casi incomprensible, no inflarse.

En la transición de una línea:

- ancho constante;
- altura constante;
- radio constante;
- centro constante;
- solo cambia material interno y contenido.

---

# 14. Transformación Composer → Navigation

## 14.1 Condición

Puede iniciar cuando:

- la pantalla deja de aceptar escritura;
- se cierra conversación;
- se abandona modal;
- se navega a destino principal;
- el usuario descarta draft;
- el sistema decide restaurar navegación.

## 14.2 Draft no vacío

Si hay texto no enviado:

- no destruirlo silenciosamente;
- preservar draft;
- pedir confirmación solo si existe riesgo real de pérdida;
- permitir transición si el draft queda persistido;
- mostrar un indicador discreto al volver.

## 14.3 Orden inverso

1. desactivar entrada;
2. ocultar cursor;
3. contraer campo;
4. reasignar controles;
5. reaparecer iconos;
6. restaurar labels;
7. reactivar navegación.

No ejecutar una simple reproducción inversa ciega si el estado cambió.

---

# 15. Micrófono → Enviar

## 15.1 Estado sin texto

```text
icon = microphone
action = voice entry
```

## 15.2 Estado con texto

```text
icon = send
action = submit
```

## 15.3 Morph

```text
microphone
   ↓ compresión
small liquid glyph
   ↓ rotación/reshaping
send arrow
```

Duración:

```yaml
minimum: 140ms
preferred: 190ms
maximum: 240ms
```

## 15.4 Contenedor

Debe usar una lente superellipse compacta:

```yaml
size: 40x40
radius: 16–18
background:
  idle: transparent
  send: Ember Glow
foreground:
  idle: Frost Gray
  send: Graphite Mist
```

## 15.5 Estado enviando

- bloquear doble envío;
- reemplazar glyph con progreso;
- conservar tamaño;
- no colapsar texto antes de aceptación local;
- mostrar fallo sin perder contenido;
- recuperar el estado anterior.

---

# 16. Botón `+` e integración con Liquid Utility Deck

## 16.1 Rol

El botón `+` no es un adjunto genérico.

Es la entrada al:

```text
Rolu Liquid Utility Deck
```

## 16.2 Estados

| Estado | Representación |
|---|---|
| reposo | `+` Frost Gray |
| hover/focus | lente suave |
| presionado | compresión |
| deck abriendo | `+` rota o se reorganiza |
| deck abierto | símbolo de cerrar o estado activado |
| deck cerrando | retorno |
| deshabilitado | Muted Gray |

## 16.3 Anclaje

El Utility Deck debe emerger desde la región del `+`, pero su panel se desarrolla sobre el dock.

```text
Utility Deck
      ↑
      │ origen causal
      +
╭──────────────────────────────╮
│ composer                     │
╰──────────────────────────────╯
```

## 16.4 Continuidad

La animación debe comunicar:

- el `+` inició el panel;
- el dock permanece como base;
- el panel no es una pantalla desconectada;
- cerrar retorna a la misma posición;
- el contexto de texto se conserva.

## 16.5 Foco y teclado

### Apertura con teclado visible

Preferencia:

- conservar draft;
- ocultar teclado si el deck requiere altura;
- mantener composer visible;
- restaurar foco al cerrar si el usuario no eligió una herramienta que cambie el flujo.

### Apertura con teclado oculto

- abrir deck directamente;
- no invocar teclado;
- regresar a composerIdle.

## 16.6 Contrato de integración

```dart
sealed class UtilityDeckResult {
  const UtilityDeckResult();
}

final class InsertTextResult extends UtilityDeckResult {
  const InsertTextResult(this.text);
  final String text;
}

final class AttachMediaResult extends UtilityDeckResult {
  const AttachMediaResult(this.assets);
  final List<ComposerAsset> assets;
}

final class InsertStickerResult extends UtilityDeckResult {
  const InsertStickerResult(this.stickerId);
  final String stickerId;
}

final class InsertRoleplayResult extends UtilityDeckResult {
  const InsertRoleplayResult(this.payload);
  final RoleplayPayload payload;
}

final class StartVoiceRecorderResult extends UtilityDeckResult {
  const StartVoiceRecorderResult();
}

final class StartMusicSessionResult extends UtilityDeckResult {
  const StartMusicSessionResult(this.trackId);
  final String trackId;
}
```

---

# 17. Teclado e IME

## 17.1 Principio

El teclado es una capa del sistema operativo.  
RASD no debe intentar imitarlo ni controlarlo visualmente más allá de los contratos permitidos.

## 17.2 Transición de foco

```text
Composer disponible
  → requestFocus
  → IME inicia
  → dock acompaña inset
  → contenido ajusta viewport
  → cursor visible
```

## 17.3 Reglas

- evitar doble animación contradictoria;
- no animar manualmente el teclado;
- observar `viewInsets`;
- conservar posición relativa;
- no dejar huecos;
- evitar rebotes;
- manejar teclados flotantes;
- manejar dictado;
- manejar hardware keyboard;
- manejar autocorrect;
- manejar composition regions;
- no enviar texto en mitad de una composición IME.

## 17.4 Hardware keyboard

Con teclado físico:

- el dock permanece cerca de la safe area;
- puede mostrar foco;
- `Enter` debe respetar configuración;
- `Shift+Enter` inserta línea;
- atajos deben estar documentados;
- Escape puede quitar foco o cerrar deck;
- Tab debe recorrer controles accesibles.

## 17.5 Enter

```yaml
chat:
  enter: send
  shift_enter: newline

roleplay_longform:
  enter: newline
  cmd_or_ctrl_enter: send
```

La app debe permitir preferencia de usuario cuando sea apropiado.

---

# 18. Safe areas y contenido

## 18.1 Reserva de espacio

El contenido scrollable debe conocer:

```text
dockHeight + bottomMargin + safeArea
```

## 18.2 Último elemento

El último mensaje o post debe poder desplazarse por encima del dock.

No debe quedar oculto bajo el vidrio.

## 18.3 Over-scroll

El contenido puede verse detrás del Liquid Glass, pero:

- debe mantener legibilidad;
- el dock debe estabilizar su material;
- no debe permitir acciones tap-through;
- el fondo no debe competir con el texto.

---

# 19. Material visual

## 19.1 Capas

```text
1. background content
2. backdrop sampling
3. blur / stabilization
4. graphite tint
5. glass fill
6. border
7. specular highlight
8. inner lens
9. controls
10. focus/active effect
```

## 19.2 Colores oficiales

```yaml
environment: Graphite Mist #17191D
secondary_environment: Soft Graphite #1E2127
surface: Slate Glass #252A32
separator: Mist Line #313743

brand: Red Panda Ember #E6533C
active: Ember Glow #FF6A4D
deep: Burnt Red #C63D2F
narrative: Soft Fur Orange #F08A5B

text_primary: Snow White #F5F7FA
text_secondary: Cool Silver #A9B0BC
text_tertiary: Muted Gray #7D8592
icon_neutral: Frost Gray #C8CED8
```

## 19.3 Configuración base

```yaml
shell:
  environment: Graphite Mist
  tint: Slate Glass 72–84%
  glass_fill: Snow White 8–12%
  border: Snow White 18–22%
  secondary_border: Mist Line
  shadow: Graphite Mist 20–36%
```

## 19.4 Navigation

```yaml
icons: Frost Gray
labels: Cool Silver
selected_icon: Red Panda Ember
selected_lens: Red Panda Ember 10–14%
focus: Ember Glow
```

## 19.5 Composer

```yaml
typed_text: Snow White
placeholder: Muted Gray
cursor: Ember Glow
plus: Frost Gray
microphone: Frost Gray
send_background: Ember Glow
send_foreground: Graphite Mist
reply_context: Cool Silver
narrative_context: Soft Fur Orange
```

---

# 20. Legibilidad sobre contenido variable

## 20.1 Problema

El dock flota sobre:

- imágenes;
- video;
- fondos claros;
- fondos oscuros;
- contenido animado;
- gradientes;
- escenas de roleplay;
- contenido del usuario.

## 20.2 Estabilización adaptativa

El material puede ajustar:

- opacidad de tint;
- intensidad de blur;
- borde;
- contraste interno;
- sombra;
- luminancia del highlight.

No debe cambiar el color de marca arbitrariamente.

## 20.3 Niveles de estabilización

```yaml
low:
  use_when: background stable and dark
  tint_alpha: 0.72
  glass_alpha: 0.08

medium:
  use_when: mixed content
  tint_alpha: 0.80
  glass_alpha: 0.10

high:
  use_when: bright or high-frequency background
  tint_alpha: 0.88
  glass_alpha: 0.12
```

## 20.4 Seguridad visual

Si la legibilidad no puede garantizarse:

- aumentar estabilización;
- reducir transparencia;
- usar superficie casi sólida;
- no sacrificar lectura para conservar “glass”.

---

# 21. Motion language

## 21.1 Principios

El movimiento debe ser:

- causal;
- continuo;
- breve;
- reversible;
- interrumpible;
- físicamente coherente;
- útil;
- no ornamental.

## 21.2 Reglas

- un elemento debe moverse hacia su función siguiente;
- evitar fade-only;
- evitar rebotes caricaturescos;
- evitar overshoot excesivo;
- no animar todo simultáneamente;
- mantener la carcasa estable;
- reducir movimiento si el usuario lo solicita;
- permitir interrupciones.

## 21.3 Capas temporales

| Capa | Inicio | Fin |
|---|---:|---:|
| shell | 0 ms | 340 ms |
| labels exit | 20 ms | 130 ms |
| icons reposition | 60 ms | 220 ms |
| lens morph | 80 ms | 300 ms |
| composer content | 160 ms | 350 ms |
| focus/cursor | después de validación | — |

---

# 22. Interrupciones

## 22.1 Regla

Toda transición debe ser interrumpible.

```text
navigation → composer en 45%
usuario vuelve
→ interpolar desde 45% hacia navigation
```

No reiniciar desde cero.

## 22.2 Repeated taps

- aplicar debounce corto;
- no perder intención;
- no ejecutar múltiples rutas;
- conservar progreso;
- resolver al último estado válido.

## 22.3 Navegación durante envío

- permitir salida si el mensaje ya está en cola local;
- preservar estado;
- no bloquear toda la app;
- mostrar confirmación solo si existe pérdida potencial.

---

# 23. Haptics

## 23.1 Uso

Haptics permitidos:

- selección de tab;
- inicio del morph;
- activación del `+`;
- snap del Utility Deck;
- envío;
- inicio/cancelación de grabación;
- error recuperable.

## 23.2 Intensidad

```yaml
tab_selection: light
morph_commit: light
utility_open: medium-light
send_success: light
send_failure: warning
record_start: medium
record_cancel: light
```

## 23.3 Restricciones

- no usar haptic en cada frame;
- no duplicar haptic de sistema;
- respetar preferencias;
- no usar vibración fuerte para acciones frecuentes.

---

# 24. Accesibilidad

## 24.1 Objetivos táctiles

Mínimo recomendado:

```text
44 × 44 px
```

Preferencia:

```text
48 × 48 px
```

El glyph puede medir 20–24 px.

## 24.2 Semántica

Navigation Dock:

- anunciar cada destino;
- anunciar seleccionado;
- indicar posición;
- permitir navegación lineal.

Composer:

- anunciar campo de mensaje;
- anunciar adjuntar;
- anunciar grabar voz;
- anunciar enviar;
- anunciar estado de envío;
- anunciar errores.

## 24.3 Morph y lectores de pantalla

No anunciar toda la animación.

Anunciar el nuevo contexto:

```text
“Barra de escritura disponible.”
```

## 24.4 Reduce Motion

Cuando está activo:

- reducir desplazamientos;
- conservar continuidad con crossfade corto;
- evitar deformación notable;
- mantener shell;
- duración 120–180 ms;
- no eliminar información de estado.

## 24.5 High contrast

- incrementar tint;
- incrementar borde;
- usar Snow White/Frost Gray;
- reducir transparencia;
- asegurar cursor visible;
- no depender de color solo.

## 24.6 Dynamic text

El dock debe soportar escalado.

Estrategias:

- ocultar labels del navbar;
- permitir composer más alto;
- conservar objetivos táctiles;
- limitar truncamiento;
- no escalar el shell sin límite;
- ofrecer modo accesible ampliado.

## 24.7 Color blindness

Estados seleccionados deben usar:

- forma;
- posición;
- iconografía;
- peso;
- no solo color.

---

# 25. RTL y localización

## 25.1 RTL

En RTL:

- orden de navegación puede reflejarse según plataforma/producto;
- campo de texto alinea correctamente;
- botón `+` puede permanecer en inicio lógico;
- enviar se ubica en fin lógico;
- morph respeta dirección;
- íconos direccionales deben reflejarse cuando corresponda.

## 25.2 Textos largos

Las labels:

- no deben ensanchar el dock;
- pueden ocultarse;
- pueden abreviarse con copy aprobado;
- deben conservar semántica accesible.

## 25.3 IME internacional

Probar:

- español;
- inglés;
- árabe;
- hebreo;
- japonés;
- chino;
- coreano;
- hindi;
- emoji;
- combinaciones diacríticas;
- texto bidireccional.

---

# 26. Arquitectura Flutter

## 26.1 Estructura de paquetes

```text
lib/
└── features/
    └── adaptive_dock/
        ├── adaptive_dock.dart
        ├── controller/
        │   ├── adaptive_dock_controller.dart
        │   ├── adaptive_dock_state.dart
        │   └── adaptive_dock_event.dart
        ├── domain/
        │   ├── dock_mode.dart
        │   ├── dock_context.dart
        │   ├── dock_geometry.dart
        │   ├── dock_transition.dart
        │   └── dock_capabilities.dart
        ├── presentation/
        │   ├── rolu_adaptive_dock.dart
        │   ├── navigation_dock_content.dart
        │   ├── composer_dock_content.dart
        │   ├── dock_shell.dart
        │   ├── dock_glass_material.dart
        │   ├── dock_lens.dart
        │   └── dock_semantics.dart
        ├── animation/
        │   ├── dock_morph_timeline.dart
        │   ├── dock_motion_spec.dart
        │   └── dock_interpolation.dart
        ├── input/
        │   ├── composer_controller.dart
        │   ├── composer_focus_coordinator.dart
        │   └── keyboard_inset_coordinator.dart
        ├── integration/
        │   ├── utility_deck_bridge.dart
        │   ├── navigation_bridge.dart
        │   ├── messaging_bridge.dart
        │   └── analytics_bridge.dart
        ├── performance/
        │   ├── glass_quality_tier.dart
        │   └── dock_performance_monitor.dart
        ├── accessibility/
        │   └── dock_accessibility_policy.dart
        └── testing/
            ├── dock_test_harness.dart
            └── dock_golden_cases.dart
```

---

# 27. Tipos principales

```dart
enum AdaptiveDockMode {
  navigation,
  navigationCompact,
  toComposer,
  composerIdle,
  composerFocused,
  composerTyping,
  composerMultiline,
  composerSending,
  composerRecording,
  utilityOpening,
  utilityOpen,
  utilityClosing,
  toNavigation,
  suspended,
  disabled,
  degraded,
}
```

## 27.1 Contexto

```dart
@immutable
final class AdaptiveDockContext {
  const AdaptiveDockContext({
    required this.routeId,
    required this.writingIsPrimary,
    required this.writingIsPersistent,
    required this.navigationCanSuspend,
    required this.utilityDeckEnabled,
    required this.voiceEnabled,
    required this.reduceMotion,
    required this.highContrast,
  });

  final String routeId;
  final bool writingIsPrimary;
  final bool writingIsPersistent;
  final bool navigationCanSuspend;
  final bool utilityDeckEnabled;
  final bool voiceEnabled;
  final bool reduceMotion;
  final bool highContrast;
}
```

## 27.2 Geometría

```dart
@immutable
final class AdaptiveDockGeometry {
  const AdaptiveDockGeometry({
    required this.width,
    required this.height,
    required this.radius,
    required this.bottomOffset,
    required this.horizontalPadding,
    required this.verticalPadding,
  });

  final double width;
  final double height;
  final double radius;
  final double bottomOffset;
  final double horizontalPadding;
  final double verticalPadding;
}
```

---

# 28. Shell Flutter

```dart
import 'dart:ui';
import 'package:flutter/material.dart';

class DockShell extends StatelessWidget {
  const DockShell({
    required this.geometry,
    required this.child,
    required this.blurSigma,
    required this.tint,
    required this.borderColor,
    super.key,
  });

  final AdaptiveDockGeometry geometry;
  final Widget child;
  final double blurSigma;
  final Color tint;
  final Color borderColor;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: geometry.width,
      height: geometry.height,
      child: ClipRSuperellipse(
        borderRadius: BorderRadius.circular(geometry.radius),
        clipBehavior: Clip.antiAlias,
        child: BackdropFilter(
          filter: ImageFilter.blur(
            sigmaX: blurSigma,
            sigmaY: blurSigma,
          ),
          child: DecoratedBox(
            decoration: ShapeDecoration(
              color: tint,
              shape: RoundedSuperellipseBorder(
                borderRadius: BorderRadius.circular(geometry.radius),
                side: BorderSide(
                  color: borderColor,
                  width: 1,
                ),
              ),
            ),
            child: child,
          ),
        ),
      ),
    );
  }
}
```

---

# 29. Controlador de transición

```dart
class AdaptiveDockController extends ChangeNotifier {
  AdaptiveDockController({
    required TickerProvider vsync,
    required this.reduceMotion,
  }) : _animation = AnimationController(
          vsync: vsync,
          duration: Duration(
            milliseconds: reduceMotion ? 160 : 340,
          ),
        );

  final bool reduceMotion;
  final AnimationController _animation;

  AdaptiveDockMode _mode = AdaptiveDockMode.navigation;

  AdaptiveDockMode get mode => _mode;
  Animation<double> get animation => _animation;

  Future<void> enterComposer() async {
    if (_mode == AdaptiveDockMode.toComposer ||
        _mode == AdaptiveDockMode.composerIdle) {
      return;
    }

    _mode = AdaptiveDockMode.toComposer;
    notifyListeners();

    await _animation.forward(from: _animation.value);

    _mode = AdaptiveDockMode.composerIdle;
    notifyListeners();
  }

  Future<void> enterNavigation() async {
    if (_mode == AdaptiveDockMode.toNavigation ||
        _mode == AdaptiveDockMode.navigation) {
      return;
    }

    _mode = AdaptiveDockMode.toNavigation;
    notifyListeners();

    await _animation.reverse(from: _animation.value);

    _mode = AdaptiveDockMode.navigation;
    notifyListeners();
  }

  @override
  void dispose() {
    _animation.dispose();
    super.dispose();
  }
}
```

En producción, el controlador debe manejar:

- cancelación;
- errores;
- navegación concurrente;
- restoration;
- app lifecycle;
- teclado;
- draft;
- Utility Deck;
- envío;
- grabación.

---

# 30. Interpolación

```dart
AdaptiveDockGeometry interpolateDockGeometry({
  required AdaptiveDockGeometry from,
  required AdaptiveDockGeometry to,
  required double t,
}) {
  return AdaptiveDockGeometry(
    width: lerpDouble(from.width, to.width, t)!,
    height: lerpDouble(from.height, to.height, t)!,
    radius: lerpDouble(from.radius, to.radius, t)!,
    bottomOffset:
        lerpDouble(from.bottomOffset, to.bottomOffset, t)!,
    horizontalPadding:
        lerpDouble(from.horizontalPadding, to.horizontalPadding, t)!,
    verticalPadding:
        lerpDouble(from.verticalPadding, to.verticalPadding, t)!,
  );
}
```

---

# 31. Arquitectura de animación interna

No reconstruir todo el árbol en cada frame.

Separar:

- shell;
- material;
- contenido saliente;
- contenido entrante;
- lens;
- glyphs;
- text metrics.

Usar:

- `AnimatedBuilder`;
- `ListenableBuilder`;
- `RepaintBoundary`;
- interpolaciones precomputadas;
- `Transform`;
- `FadeTransition`;
- `SlideTransition` moderado;
- `CustomPainter` solo cuando aporte valor;
- shaders solo en tier alto.

---

# 32. Rendimiento

## 32.1 Presupuesto por frame

| Refresh | Presupuesto total |
|---:|---:|
| 60 Hz | 16.67 ms |
| 90 Hz | 11.11 ms |
| 120 Hz | 8.33 ms |

Objetivos internos:

```yaml
60hz:
  ui_p95: <= 8ms
  raster_p95: <= 8ms
120hz:
  ui_p95: <= 4ms
  raster_p95: <= 4ms
```

## 32.2 KPI de jank

```yaml
transition_jank_rate:
  target: < 0.5%
  stretch: < 0.1%
```

## 32.3 Reglas Flutter

- medir en profile mode;
- usar dispositivo físico;
- no evaluar rendimiento en debug;
- limitar clips;
- preferir `ClipRSuperellipse` sobre `ClipPath` arbitrario;
- evitar `Opacity` animado como wrapper costoso;
- usar transiciones de opacidad optimizadas;
- reducir blur en dispositivos débiles;
- no recalcular texto innecesariamente;
- mantener capas estables;
- inspeccionar DevTools Performance;
- probar con contenido animado detrás;
- probar con teclado.

---

# 33. Tiers gráficos

## Tier A — Full Liquid

```yaml
blur: 20–28
dynamic_refraction: true
specular_highlight: true
adaptive_stabilization: true
shader_effects: allowed
target: high-end devices
```

## Tier B — Balanced

```yaml
blur: 14–20
dynamic_refraction: limited
specular_highlight: static
adaptive_stabilization: true
target: default
```

## Tier C — Reduced

```yaml
blur: 8–12
dynamic_refraction: false
specular_highlight: minimal
adaptive_stabilization: coarse
target: low-end or thermal pressure
```

## Tier D — Solid fallback

```yaml
blur: 0
surface: Slate Glass opaque
border: Mist Line
motion: reduced
target:
  - accessibility
  - severe performance degradation
  - unsupported platform
```

---

# 34. Selección de tier

Factores:

- device class;
- measured frame times;
- thermal state;
- battery saver;
- reduce transparency;
- reduce motion;
- app lifecycle;
- concurrent video;
- keyboard animation;
- GPU capability.

No cambiar de tier continuamente.  
Aplicar hysteresis.

---

# 35. Telemetría

## 35.1 Eventos

```yaml
rasd_mode_changed:
  from:
  to:
  route_id:
  duration_ms:
  interrupted:
  reduce_motion:
  quality_tier:

rasd_transition_frame_metrics:
  ui_p95_ms:
  raster_p95_ms:
  jank_frames:
  total_frames:

rasd_composer_focused:
  source:
  keyboard_visible:
  time_to_ready_ms:

rasd_message_send:
  content_type:
  draft_length_bucket:
  latency_to_local_ack_ms:
  success:

rasd_utility_open:
  keyboard_was_visible:
  source:
  duration_ms:

rasd_accessibility_mode:
  screen_reader:
  high_contrast:
  reduce_motion:
  text_scale_bucket:
```

## 35.2 Privacidad

No registrar:

- texto escrito;
- contenido de mensajes;
- nombres de usuario;
- media;
- datos de roleplay privados;
- dictado;
- audio;
- clipboard.

---

# 36. KPIs de producto

## 36.1 Eficiencia

| KPI | Target |
|---|---:|
| Tiempo tab→composer listo | ≤ 420 ms |
| Tiempo tap→cursor listo | ≤ 500 ms |
| Tiempo composer→navbar | ≤ 380 ms |
| Error de tap por objetivos pequeños | < 0.5% |
| Doble envío accidental | < 0.05% |
| Apertura Utility Deck | ≤ 350 ms |

## 36.2 Comprensión

| KPI | Target |
|---|---:|
| Usuarios que entienden `+` sin onboarding | ≥ 90% |
| Usuarios que identifican estado seleccionado | ≥ 95% |
| Confusión navbar/composer | < 2% |
| Abandono tras focus | < 3% |

## 36.3 Calidad percibida

| KPI | Target |
|---|---:|
| “Se siente premium” | ≥ 4.6/5 |
| “La transición es natural” | ≥ 4.6/5 |
| “No estorba el contenido” | ≥ 4.5/5 |
| “Es fácil escribir” | ≥ 4.7/5 |

## 36.4 Accesibilidad

| KPI | Target |
|---|---:|
| Flujos completos con screen reader | 100% |
| Flujos completos con reduce motion | 100% |
| Objetivos táctiles conformes | 100% |
| Contraste validado | 100% |
| Texto 200% usable | 100% de flujos críticos |

---

# 37. Pruebas unitarias

Probar:

- transición válida;
- transición inválida;
- estado concurrente;
- draft vacío;
- draft no vacío;
- multiline;
- max height;
- send;
- failure;
- utility result;
- keyboard inset;
- reduce motion;
- tier degrade;
- restoration;
- interruption.

---

# 38. Widget tests

Casos:

1. Navigation Dock inicial.
2. Selección de tab.
3. Entrada a composer.
4. Foco.
5. Texto vacío.
6. Texto no vacío.
7. Mic → send.
8. Multiline.
9. Scroll interno.
10. Apertura de Utility Deck.
11. Cierre del deck.
12. Envío exitoso.
13. Envío fallido.
14. Regreso a navegación.
15. RTL.
16. texto escalado.
17. screen reader semantics.
18. teclado físico.
19. teclado virtual.
20. reduce motion.

---

# 39. Golden tests

Resoluciones:

- 320×568;
- 360×640;
- 375×812;
- 390×844;
- 412×915;
- 430×932;
- 600×960;
- 768×1024;
- foldable pane;
- landscape.

Estados:

- navigation;
- selected;
- composer idle;
- focused;
- typing;
- multiline;
- sending;
- utility open anchor;
- high contrast;
- reduced tier;
- RTL.

---

# 40. Pruebas de rendimiento

Escenarios:

- feed estático;
- video detrás;
- imagen brillante detrás;
- lista desplazándose;
- teclado entrando;
- teclado saliendo;
- morph con blur;
- Utility Deck;
- 120 Hz;
- dispositivo bajo;
- battery saver;
- thermal throttling.

Medir:

- UI frame time;
- raster frame time;
- shader compilation;
- memory;
- layer count;
- texture allocation;
- jank;
- input latency;
- keyboard synchronization.

---

# 41. Pruebas de interacción

## 41.1 Interruption matrix

| Inicio | Interrupción | Resultado |
|---|---|---|
| nav→composer | back | nav |
| nav→composer | tap plus | composer then deck or queue |
| composer→nav | new message context | composer |
| utility opening | dismiss | composer |
| sending | leave screen | queued |
| recording | app background | pause/cancel per policy |

## 41.2 Stress

- 20 taps rápidos;
- route changes;
- rotation;
- resize;
- text paste enorme;
- 100 emojis;
- IME composition;
- attachment result delayed;
- network loss;
- app suspend;
- memory pressure.

---

# 42. Seguridad y privacidad

## 42.1 Texto

- no enviar hasta acción explícita;
- preservar composition;
- proteger drafts;
- limpiar en logout según política;
- no loguear contenido.

## 42.2 Micrófono

- permiso explícito;
- indicador visible;
- cancelación clara;
- no iniciar por tap accidental;
- haptic de confirmación;
- manejar interrupciones.

## 42.3 Media

- mostrar permisos contextuales;
- no acceder a galería sin acción;
- no cargar media antes de confirmación;
- usar contratos seguros con Utility Deck.

---

# 43. Restauración de estado

Persistir:

- modo lógico;
- draft;
- reply context;
- attachments pendientes;
- selección de tab;
- Utility Deck layout fuera de RASD;
- preferencia de envío;
- calidad gráfica si es estable.

No persistir:

- frame exacto de transición;
- blur temporal;
- haptic;
- pressed state;
- cursor blink.

---

# 44. Fallos y recuperación

## 44.1 Fallo de envío

- conservar texto;
- mostrar estado recuperable;
- restablecer enviar;
- ofrecer retry;
- no convertir a navbar.

## 44.2 Fallo de Utility Deck

- mantener composer;
- mostrar error no bloqueante;
- restaurar `+`;
- no perder draft.

## 44.3 Fallo de shader

- degradar a Tier B/C/D;
- no cerrar app;
- registrar métrica técnica;
- mantener funcionalidad.

## 44.4 Fallo de teclado

- permitir tap de nuevo;
- mantener dock visible;
- evitar loop de focus;
- ofrecer hardware input.

---

# 45. Feature flags

```yaml
rasd_enabled: true
rasd_liquid_morph_enabled: true
rasd_dynamic_glass_enabled: true
rasd_utility_deck_enabled: true
rasd_voice_enabled: true
rasd_adaptive_quality_enabled: true
rasd_multiline_enabled: true
rasd_reduce_motion_v2_enabled: true
```

---

# 46. Rollout

## Fase 0 — Internal

- equipo;
- debug overlay;
- performance traces;
- accessibility review.

## Fase 1 — 1%

- dispositivos high-end;
- métricas;
- crash-free;
- jank.

## Fase 2 — 10%

- diversidad;
- teclados;
- Android vendors;
- iOS versions.

## Fase 3 — 50%

- cohortes;
- comportamiento;
- Utility Deck.

## Fase 4 — 100%

Solo si:

- crash-free cumple;
- jank cumple;
- accesibilidad cumple;
- no existe pérdida de drafts;
- no aumenta error de envío;
- feedback cualitativo es positivo.

---

# 47. Criterios de aceptación

Una implementación es aceptable si:

1. utiliza una sola shell persistente;
2. no muestra navbar y composer simultáneos;
3. conserva centro horizontal;
4. conserva borde inferior durante multiline;
5. usa superellipse continua;
6. no usa cápsula `radius = height / 2`;
7. transición completa ≤ 420 ms;
8. transición interrumpible;
9. draft no se pierde;
10. teclado no tapa el dock;
11. último contenido no queda oculto;
12. objetivos táctiles cumplen;
13. screen reader funciona;
14. reduce motion funciona;
15. contraste cumple;
16. Utility Deck se ancla al `+`;
17. no hay doble envío;
18. error recupera contenido;
19. performance cumple;
20. no existen colores hardcoded fuera del sistema;
21. no existe `TextField` encapsulado visualmente como segunda cápsula;
22. navegación vuelve correctamente;
23. RTL funciona;
24. multiline se limita a 116 px;
25. scroll interno funciona;
26. material degrada con gracia;
27. telemetría no contiene contenido privado;
28. tests críticos pasan;
29. feature flags permiten rollback;
30. comportamiento es consistente en iOS y Android.

---

# 48. Criterios de rechazo

Rechazar si:

- aparece un input encima del navbar;
- el navbar desaparece con fade y otro widget aparece;
- el dock cambia de centro;
- la altura salta;
- el teclado lo cubre;
- se usa una cápsula perfecta;
- el radio crece a la mitad de la altura;
- el composer crece hacia abajo;
- los iconos vuelan sin causalidad;
- la animación no puede interrumpirse;
- se pierde texto;
- enviar cambia de posición;
- el Utility Deck parece no relacionado;
- blur causa jank;
- el fallback destruye legibilidad;
- screen reader no anuncia controles;
- text scale rompe layout;
- el acento rojo domina;
- existe tap-through;
- se registran mensajes en analytics;
- no hay pruebas en dispositivo físico.

---

# 49. Anti-patrones

## 49.1 Double bar

```text
[ composer ]
[ navbar   ]
```

Prohibido en contextos RASD.

## 49.2 Nested pill

```text
[ shell [ input pill ] ]
```

Prohibido como default.

## 49.3 Fade swap

```text
navbar opacity 0
composer opacity 1
```

Insuficiente.

## 49.4 Elastic toy

Overshoot fuerte y rebote repetido.

No premium.

## 49.5 Permanent glow

Ember Glow siempre activo.

Pierde jerarquía.

## 49.6 Glass at all costs

Mantener transparencia aunque no se lea.

Prohibido.

## 49.7 Hardcoded route logic

```dart
if (route == '/chat/123') ...
```

Usar capacidades contextuales.

---

# 50. Roadmap técnico

## RASD-001 — Foundation

- tokens;
- enums;
- context;
- geometry;
- shell sólida;
- navegación.

## RASD-002 — Superellipse

- `ClipRSuperellipse`;
- `RoundedSuperellipseBorder`;
- golden tests;
- responsive geometry.

## RASD-003 — Composer

- text controller;
- focus;
- mic/send;
- multiline;
- drafts.

## RASD-004 — Morph

- timeline;
- icon motion;
- lens;
- interruption;
- reduce motion.

## RASD-005 — Keyboard

- insets;
- hardware;
- IME composition;
- rotation.

## RASD-006 — Liquid Glass

- blur;
- tint;
- stabilization;
- quality tiers;
- fallback.

## RASD-007 — Utility Deck Bridge

- plus;
- open/close;
- results;
- focus restoration.

## RASD-008 — Accessibility

- semantics;
- touch;
- text scale;
- contrast;
- RTL.

## RASD-009 — Performance

- profiling;
- traces;
- 60/120 Hz;
- thermal;
- adaptive tier.

## RASD-010 — Production

- telemetry;
- feature flags;
- rollout;
- crash recovery;
- documentation.

---

# 51. Definition of Done

```yaml
functional:
  navigation: pass
  composer: pass
  multiline: pass
  keyboard: pass
  utility_bridge: pass
  send_recovery: pass

visual:
  superellipse: pass
  morph_continuity: pass
  color_system: pass
  glass_tiers: pass

accessibility:
  semantics: pass
  reduce_motion: pass
  text_scale: pass
  contrast: pass
  rtl: pass

performance:
  60hz: pass
  120hz_target_devices: pass
  low_end_fallback: pass
  jank_target: pass

quality:
  unit_tests: pass
  widget_tests: pass
  golden_tests: pass
  integration_tests: pass
  physical_devices: pass

operations:
  analytics_privacy: pass
  feature_flags: pass
  rollback: pass
  documentation: pass
```

---

# 52. Prompt operativo para IA de diseño y código

```text
Actúa como custodio del Rolu Adaptive Superellipse Dock (RASD).

RASD es una única carcasa superellipse flotante que funciona como navegación
y se transforma en compositor contextual. No debes implementar dos barras
simultáneas ni reemplazar una por otra mediante un fade simple.

Principios obligatorios:
1. La forma permanece; la intención cambia.
2. El centro horizontal permanece fijo.
3. El borde inferior permanece fijo durante multiline.
4. La altura estándar es 64 px.
5. El radio estándar es 27 px.
6. La altura multilínea máxima es 116 px.
7. La forma es RoundedSuperellipse, no una cápsula.
8. El compositor crece hacia arriba.
9. El campo está integrado en la shell, no dentro de una cápsula adicional.
10. El morph dura entre 280 y 420 ms y debe ser interrumpible.
11. El botón + abre el Rolu Liquid Utility Deck.
12. El micrófono se transforma en enviar cuando existe texto.
13. El teclado no debe ocultar el dock.
14. Debe soportar reduce motion, high contrast, RTL y escalado de texto.
15. Debe usar la Red Panda Premium Color System.
16. Debe tener tiers gráficos y fallback sólido.
17. Debe medirse en profile mode sobre dispositivos físicos.
18. No debes registrar contenido de mensajes.
19. No debes hardcodear colores, rutas ni estados.
20. Toda decisión debe incluir justificación, riesgo y prueba.

Al generar una solución, devuelve:
- estado o transición;
- geometría;
- tokens;
- timeline;
- árbol de widgets;
- contratos;
- accesibilidad;
- rendimiento;
- tests;
- edge cases;
- criterios de aceptación.
```

---

# 53. Formato de salida obligatorio para la IA

```yaml
rasd_decision:
  feature:
  context:
    route_capability:
    writing_is_primary:
    writing_is_persistent:

  mode:
    from:
    to:

  geometry:
    width:
    height:
    radius:
    horizontal_margin:
    bottom_offset:
    growth_direction:

  visual:
    quality_tier:
    shell_tint:
    border:
    icons:
    active_color:

  motion:
    duration_ms:
    curve:
    interruptible:
    reduce_motion_fallback:

  input:
    focus_policy:
    keyboard_policy:
    multiline_policy:
    draft_policy:

  accessibility:
    touch_target:
    semantics:
    contrast:
    rtl:
    text_scale:

  performance:
    frame_budget_ms:
    repaint_boundaries:
    blur_policy:
    profiling_required:

  testing:
    unit:
    widget:
    golden:
    integration:
    performance:

  risks:
    - risk:
      mitigation:

  acceptance:
    status:
    unmet_requirements:
```

---

# 54. Auditoría automática

Una IA de revisión debe buscar:

```text
❌ BottomNavigationBar + composer visibles
❌ ClipRRect en lugar de ClipRSuperellipse sin justificación
❌ radius == height / 2
❌ color literal
❌ ruta hardcodeada
❌ Opacity animado costoso
❌ blur sin fallback
❌ draft eliminado
❌ keyboard inset ignorado
❌ touch target menor a 44
❌ send habilitado durante composition IME
❌ analytics con text
❌ no reduce motion
❌ no RTL
❌ no interruption
❌ maxHeight no limitado
```

Debe aprobar:

```text
✅ shell persistente
✅ estado tipado
✅ geometría centralizada
✅ transición reversible
✅ material degradable
✅ accesibilidad
✅ tests
✅ métricas
✅ privacidad
```

---

# 55. Referencias técnicas oficiales

1. Apple Human Interface Guidelines — Tab bars  
   https://developer.apple.com/design/human-interface-guidelines/tab-bars

2. Apple Human Interface Guidelines — Materials / Liquid Glass  
   https://developer.apple.com/design/human-interface-guidelines/materials

3. Apple Developer — Meet Liquid Glass, WWDC25  
   https://developer.apple.com/videos/play/wwdc2025/219/

4. Flutter API — `RoundedSuperellipseBorder`  
   https://api.flutter.dev/flutter/painting/RoundedSuperellipseBorder-class.html

5. Flutter API — `ClipRSuperellipse`  
   https://api.flutter.dev/flutter/widgets/ClipRSuperellipse-class.html

6. Flutter — Performance best practices  
   https://docs.flutter.dev/perf/best-practices

7. Flutter — Rendering performance  
   https://docs.flutter.dev/perf/rendering-performance

8. Flutter — Impeller rendering engine  
   https://docs.flutter.dev/perf/impeller

9. Flutter DevTools — Performance view  
   https://docs.flutter.dev/tools/devtools/performance

10. Flutter — Build modes  
    https://docs.flutter.dev/testing/build-modes

---

# 56. Decisión final

> **RASD debe implementarse como una superellipse continua flotante de 64 px de altura y 27 px de radio visual, centrada horizontalmente, anclada a la safe area inferior y capaz de reorganizar su contenido entre navegación y escritura sin sustituir su carcasa.**

En una línea:

```text
╭────────────────────────────────────╮
│ Inicio  Explorar  Crear  Chat  Yo  │
╰────────────────────────────────────╯
```

Durante el cambio:

```text
╭────────────────────────────────────╮
│   ·      ·     Escribe…      ·     │
╰────────────────────────────────────╯
```

Como compositor:

```text
╭────────────────────────────────────╮
│  +   Escribe un mensaje…      🎙   │
╰────────────────────────────────────╯
```

Con texto:

```text
╭────────────────────────────────────╮
│  +   Hola, ¿cómo estás?       ➤    │
╰────────────────────────────────────╯
```

Multilínea:

```text
╭────────────────────────────────────╮
│  +  Este mensaje utiliza varias    │
│     líneas, pero la shell conserva │
│     su identidad.              ➤   │
╰────────────────────────────────────╯
```

La ventaja competitiva no proviene únicamente de la forma.  
Proviene de la suma de:

- continuidad;
- contextualidad;
- geometría;
- material;
- movimiento;
- rendimiento;
- accesibilidad;
- integración;
- disciplina.

**RASD debe sentirse como un objeto que entiende qué necesita hacer el usuario y reorganiza su materia para ayudarlo.**

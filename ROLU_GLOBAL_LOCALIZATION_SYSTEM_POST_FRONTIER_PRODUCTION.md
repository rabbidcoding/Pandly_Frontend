---
name: rolu-global-localization-system
title: "Rolu Global Localization System"
short_name: "RGLS"
version: "1.0.0"
status: "Production Candidate"
date: "2026-07-23"
language: "es-419"
artifact_type: "AI coding-assistant skill"
product:
  name: "Rolu"
  category: ["Social", "Roleplay", "Messaging", "Creator Platform"]
technology:
  framework: "Flutter"
  localization_stack:
    - "flutter_localizations"
    - "gen-l10n"
    - "ARB"
    - "intl"
  intl_version_reference: "^0.20.3"
supported_platforms: ["Android", "iOS", "Web", "Linux", "macOS", "Windows"]
initial_locales: ["en", "es", "es_MX", "pt_BR", "de", "fr"]
future_locales: ["ar", "ja", "ko", "zh_Hans", "zh_Hant", "hi", "id", "tr"]
owners:
  - "Product Design"
  - "Flutter Engineering"
  - "Localization Engineering"
  - "Content Design"
  - "Accessibility"
  - "Quality Engineering"
  - "Trust & Safety"
---

# ROLU GLOBAL LOCALIZATION SYSTEM

## Skill Post-Frontier Production para internacionalización, traducción y localización en Flutter

> **Propósito:** diseñar, instalar, implementar, validar y operar un sistema global de internacionalización para Rolu que sea type-safe, escalable, auditable, accesible, compatible con RTL, preparado para traducción humana y asistida por AI, y seguro para una app social/roleplay con contenido dinámico.

---

# 0. Contrato de la skill

## 0.1 Objetivo

Esta skill debe permitir que una IA de código, un agente de traducción o un equipo humano:

- instale el stack oficial de localización de Flutter;
- configure `gen-l10n`;
- cree y mantenga archivos ARB;
- genere APIs type-safe;
- traduzca UI estática;
- formatee plurales, fechas, horas, números y monedas;
- soporte selección gramatical cuando sea necesaria;
- gestione variantes regionales;
- mantenga terminología consistente;
- valide placeholders;
- detecte traducciones faltantes;
- pruebe expansión de texto;
- pruebe RTL;
- preserve accesibilidad;
- evite strings hardcoded;
- proteja contenido privado;
- permita traducción asistida por AI sin errores silenciosos;
- integre traducción con CI/CD;
- soporte rollout progresivo por idioma;
- permita rollback.

## 0.2 Resultado obligatorio

Una implementación conforme debe:

1. utilizar `flutter_localizations`;
2. utilizar `gen-l10n`;
3. utilizar archivos ARB;
4. utilizar `intl`;
5. generar `AppLocalizations`;
6. configurar `supportedLocales`;
7. configurar `localizationsDelegates`;
8. eliminar strings UI hardcoded;
9. validar placeholders;
10. soportar pluralización ICU;
11. soportar fechas y números por locale;
12. soportar RTL;
13. tener fallback claro;
14. tener pruebas;
15. tener pseudo-localización;
16. tener glossary;
17. tener CI;
18. tener control de calidad lingüístico;
19. tener política para AI translation;
20. tener rollout y rollback.

## 0.3 Principio rector

> **No traducir palabras. Localizar intención, función, tono y contexto.**

Una traducción correcta debe:

- caber en la interfaz;
- mantener el tono;
- respetar la cultura;
- conservar la función;
- evitar ambigüedad;
- preservar seguridad;
- mantener consistencia;
- funcionar con pluralización y variables;
- respetar dirección de texto;
- ser accesible.

---

# 1. Decisión tecnológica

## 1.1 Stack oficial

```text
flutter_localizations
        +
gen-l10n
        +
ARB
        +
intl
```

## 1.2 Motivos

- integración oficial con Flutter;
- generación de código;
- getters tipados;
- soporte ICU;
- pluralización;
- select/gender;
- formatos de fecha;
- formatos numéricos;
- soporte bidireccional;
- compatibilidad con herramientas profesionales;
- menor dependencia externa;
- mejor auditabilidad;
- integración con Material y Cupertino.

## 1.3 Dependencias

```yaml
dependencies:
  flutter:
    sdk: flutter

  flutter_localizations:
    sdk: flutter

  intl: ^0.20.3
```

La resolución exacta debe quedar en `pubspec.lock`.

## 1.4 Instalación

```bash
flutter pub add flutter_localizations --sdk=flutter
flutter pub add intl
flutter pub get
```

---

# 2. Configuración base

## 2.1 pubspec.yaml

```yaml
dependencies:
  flutter:
    sdk: flutter

  flutter_localizations:
    sdk: flutter

  intl: ^0.20.3

flutter:
  generate: true
```

## 2.2 l10n.yaml

Crear en la raíz:

```yaml
arb-dir: lib/l10n
template-arb-file: app_en.arb
output-localization-file: app_localizations.dart
output-class: AppLocalizations
synthetic-package: false
nullable-getter: false
use-escaping: true
required-resource-attributes: true
untranslated-messages-file: build/l10n/untranslated_messages.json
format: true
```

## 2.3 Generación

```bash
flutter gen-l10n
```

Las versiones modernas de Flutter generan localizaciones en código fuente; no se debe depender del antiguo paquete sintético `package:flutter_gen`.

---

# 3. Estructura de archivos

```text
lib/
├── l10n/
│   ├── app_en.arb
│   ├── app_es.arb
│   ├── app_es_MX.arb
│   ├── app_pt_BR.arb
│   ├── app_de.arb
│   ├── app_fr.arb
│   └── app_localizations.dart
└── localization/
    ├── rolu_localization.dart
    ├── locale_controller.dart
    ├── locale_policy.dart
    ├── locale_preferences.dart
    ├── locale_resolution.dart
    ├── localized_formatters.dart
    ├── localization_diagnostics.dart
    └── localization_analytics.dart
```

Para una app grande, la fuente editorial puede separarse por features:

```text
localization_sources/
├── core/
├── auth/
├── home/
├── social/
├── chat/
├── roleplay/
├── communities/
├── profile/
├── settings/
├── accessibility/
├── trust_safety/
└── errors/
```

El output final debe producir ARB válidos para `gen-l10n`.

---

# 4. Estrategia de locales

## 4.1 Primera fase

```text
en
es
es_MX
pt_BR
de
fr
```

## 4.2 Segunda fase

```text
ar
ja
ko
zh_Hans
zh_Hant
```

## 4.3 Tercera fase

```text
hi
id
tr
it
pl
nl
```

## 4.4 Locale base

El locale template debe permanecer estable. Se recomienda `en` para una app global, aunque `es` es válido si el equipo redacta originalmente en español.

## 4.5 Variantes regionales

- `es`: español neutral.
- `es_MX`: vocabulario, tono y formatos mexicanos.
- `pt_BR`: portugués de Brasil.
- `zh_Hans`: chino simplificado.
- `zh_Hant`: chino tradicional.

No asumir que idioma, país, script, timezone y moneda son equivalentes.

---

# 5. Convención de claves

## 5.1 Formato

```text
featureSectionElementPurpose
```

Ejemplos:

```text
homeWelcomeTitle
chatComposerPlaceholder
roleplayDiceRollAction
profileEditDisplayNameLabel
settingsLanguageTitle
errorNetworkUnavailableMessage
```

## 5.2 Prohibido

```text
text1
button2
labelA
home_title_v2
translation_123
```

## 5.3 Claves semánticas

La key describe función, no el texto literal.

Incorrecto:

```text
open
```

Correcto:

```text
mediaPickerOpenAction
communityOpenStatus
menuOpenAction
```

No reutilizar una traducción solo porque el source coincide.

---

# 6. ARB canónico

## 6.1 Ejemplo

```json
{
  "@@locale": "en",

  "appName": "Rolu",
  "@appName": {
    "description": "Official product name. Do not translate."
  },

  "homeWelcome": "Welcome back, {username}",
  "@homeWelcome": {
    "description": "Greeting shown at the top of Home for a returning user.",
    "placeholders": {
      "username": {
        "type": "String",
        "example": "Gerson"
      }
    }
  }
}
```

## 6.2 Metadatos obligatorios

Cada mensaje debe incluir:

- `description`;
- placeholder type;
- placeholder example;
- notas de marca;
- contexto de pantalla;
- nivel de riesgo cuando aplique.

`required-resource-attributes: true` obliga a mantener contexto suficiente.

---

# 7. Integración Flutter

```dart
import 'package:flutter/material.dart';
import 'l10n/app_localizations.dart';

class RoluApp extends StatelessWidget {
  const RoluApp({
    required this.locale,
    super.key,
  });

  final Locale? locale;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      locale: locale,
      localizationsDelegates:
          AppLocalizations.localizationsDelegates,
      supportedLocales:
          AppLocalizations.supportedLocales,
      onGenerateTitle: (context) =>
          AppLocalizations.of(context).appName,
      home: const HomeScreen(),
    );
  }
}
```

Extension:

```dart
import 'package:flutter/widgets.dart';
import '../l10n/app_localizations.dart';

extension RoluLocalizationContext on BuildContext {
  AppLocalizations get l10n =>
      AppLocalizations.of(this);
}
```

Uso:

```dart
Text(context.l10n.homeWelcome(username));
```

---

# 8. Locale Controller

```dart
import 'package:flutter/material.dart';

class LocaleController extends ChangeNotifier {
  LocaleController({
    Locale? initialLocale,
  }) : _locale = initialLocale;

  Locale? _locale;

  Locale? get locale => _locale;

  void useSystemLocale() {
    _locale = null;
    notifyListeners();
  }

  void setLocale(Locale locale) {
    if (_locale == locale) return;
    _locale = locale;
    notifyListeners();
  }
}
```

## 8.1 Resolución

Prioridad:

```text
1. Preferencia explícita del usuario
2. Preferencia sincronizada de cuenta
3. Locale del sistema
4. language + script + country
5. language + script
6. language
7. fallback
```

Nunca mostrar keys crudas.

---

# 9. Pluralización ICU

```json
{
  "onlineUsers": "{count, plural, =0{Nobody is online} =1{1 person online} other{{count} people online}}",
  "@onlineUsers": {
    "description": "Number of users currently online.",
    "placeholders": {
      "count": {
        "type": "int",
        "example": "42"
      }
    }
  }
}
```

Español:

```json
{
  "onlineUsers": "{count, plural, =0{Nadie está en línea} =1{1 persona en línea} other{{count} personas en línea}}"
}
```

No concatenar:

```dart
'$count users'
```

Los idiomas pueden requerir `zero`, `one`, `two`, `few`, `many` y `other`.

---

# 10. Select y género

```json
{
  "roleplayTurnOwner": "{actorType, select, user{Your turn} character{Character's turn} narrator{Narrator's turn} other{Next turn}}",
  "@roleplayTurnOwner": {
    "description": "Indicates whose turn it is in a roleplay session.",
    "placeholders": {
      "actorType": {
        "type": "String"
      }
    }
  }
}
```

Política:

- preferir lenguaje neutral;
- no pedir género solo para resolver gramática;
- incluir opción `other`;
- evitar inferencias;
- proteger privacidad.

---

# 11. Placeholders

Cada placeholder debe:

- tener nombre semántico;
- tipo;
- example;
- descripción;
- conservarse exactamente;
- no traducirse;
- no cambiar de cantidad.

Correcto:

```json
{
  "chatTypingIndicator": "{username} is typing…",
  "@chatTypingIndicator": {
    "description": "Shown when another user is typing in chat.",
    "placeholders": {
      "username": {
        "type": "String",
        "example": "Alex"
      }
    }
  }
}
```

---

# 12. Fechas, horas y timezone

## 12.1 Fechas

```dart
DateFormat.yMMMd(locale).format(value);
```

## 12.2 Hora

```dart
DateFormat.Hm(locale)
DateFormat.jm(locale)
```

## 12.3 Regla crítica

Locale y timezone son diferentes:

- locale define formato;
- timezone define instante local.

Nunca inferir timezone desde el idioma.

## 12.4 Fechas relativas

No concatenar:

```text
5 + " minutes ago"
```

Crear mensajes ICU o utilizar un formatter validado.

---

# 13. Números, monedas y porcentajes

## 13.1 Decimal

```dart
NumberFormat.decimalPattern(locale)
```

## 13.2 Compacto

```dart
NumberFormat.compact(locale: locale)
```

Usar para seguidores o vistas, no para pagos ni límites críticos.

## 13.3 Moneda

```dart
NumberFormat.currency(
  locale: locale,
  name: currencyCode,
)
```

No inferir moneda solo del idioma.

## 13.4 Porcentaje

```dart
NumberFormat.percentPattern(locale)
```

No añadir `%` manualmente.

---

# 14. Formatters centralizados

```dart
import 'package:intl/intl.dart';

abstract final class RoluLocalizedFormatters {
  RoluLocalizedFormatters._();

  static String date(
    DateTime value,
    String locale,
  ) {
    return DateFormat.yMMMd(locale).format(value);
  }

  static String time(
    DateTime value,
    String locale, {
    required bool use24Hour,
  }) {
    final format = use24Hour
        ? DateFormat.Hm(locale)
        : DateFormat.jm(locale);

    return format.format(value);
  }

  static String compactNumber(
    num value,
    String locale,
  ) {
    return NumberFormat.compact(
      locale: locale,
    ).format(value);
  }

  static String currency({
    required num value,
    required String locale,
    required String currencyCode,
  }) {
    return NumberFormat.currency(
      locale: locale,
      name: currencyCode,
    ).format(value);
  }
}
```

---

# 15. Texto enriquecido

No construir frases con varios widgets rígidos:

```dart
Text('Read ')
Text('Terms')
Text(' and ')
Text('Privacy')
```

La traducción puede cambiar el orden.

Usar placeholders semánticos y un renderer seguro.

El renderer debe:

- conservar orden localizado;
- mapear enlaces;
- evitar HTML inseguro;
- mantener semantics;
- soportar RTL.

---

# 16. Copy del backend

Preferir:

```json
{
  "message_key": "error.rateLimit",
  "params": {
    "minutes": 5
  }
}
```

La app localiza.

No mostrar stack traces ni errores internos.

Contenido editorial remoto debe incluir:

- locale;
- versión;
- fallback;
- estado de publicación.

---

# 17. Tono Rolu

El copy debe sentirse:

- cercano;
- premium;
- natural;
- Gen Z sin slang forzado;
- inclusivo;
- claro;
- expresivo;
- no infantil;
- no corporativo rígido.

Roleplay puede ser inmersivo, pero debe distinguir:

- navegación;
- acción;
- narrativa;
- sistema;
- seguridad.

No traducir slang literalmente.

---

# 18. Glossary

Archivo:

```text
localization/glossary.yaml
```

Ejemplo:

```yaml
Rolu:
  translate: false
  definition: "Product brand."

Roleplay:
  preferred:
    en: "Roleplay"
    es: "Roleplay"
    es_MX: "Roleplay"
    pt_BR: "Roleplay"

World:
  context: "A themed social/roleplay space."
  forbidden:
    es:
      - "planeta"
```

Terminología protegida:

- Rolu;
- Red Panda;
- Liquid Utility Deck;
- Adaptive Superellipse Dock;
- Credits;
- Roleplay;
- World;
- Character;
- Party;
- Community.

---

# 19. Translation Memory y estados

Mantener:

- source;
- target;
- locale;
- key;
- version;
- reviewer;
- status;
- timestamp;
- glossary matches.

Estados:

```yaml
translation_status:
  draft:
  machine_generated:
  ai_assisted:
  human_reviewed:
  linguistic_qa:
  product_approved:
  released:
  deprecated:
```

Requisitos:

| Contenido | Estado mínimo |
|---|---|
| UI general | Human reviewed |
| Onboarding | Product approved |
| Pagos | Linguistic QA |
| Seguridad | Product + legal review |
| Trust & Safety | Specialist review |
| Marketing | Brand review |
| Roleplay flavor copy | Human reviewed |

---

# 20. Traducción asistida por AI

## 20.1 Permitido

AI puede:

- generar primera traducción;
- detectar inconsistencias;
- sugerir alternativas;
- verificar placeholders;
- comprobar glossary;
- resumir cambios;
- generar pseudo-locales;
- identificar strings ambiguos;
- revisar expansión;
- detectar lenguaje antinatural.

## 20.2 No publicar automáticamente

Requieren revisión humana:

- legal;
- pagos;
- sanciones;
- privacidad;
- moderación;
- seguridad;
- consentimiento;
- contenido sensible.

## 20.3 Prompt normativo

```text
Translate the ARB message for locale {locale}.

Context:
{description}

Source:
{source}

Placeholders:
{placeholders}

Glossary:
{glossary}

Rules:
- Preserve every placeholder exactly.
- Do not add or remove ICU branches.
- Preserve non-translatable brand names.
- Prefer natural product language over literal translation.
- Keep meaning, tone, and action.
- Avoid offensive or unsafe wording.
- Return only the translated message.
```

## 20.4 Validación

Toda salida AI debe pasar:

- JSON parse;
- placeholder parity;
- ICU parse;
- glossary;
- punctuation;
- length;
- risk-based human review.

---

# 21. Privacidad

No enviar a servicios externos:

- mensajes privados;
- nombres reales;
- emails;
- teléfonos;
- contenido de menores;
- reportes;
- contenido moderado;
- datos personales;
- secrets;
- tokens.

Los ejemplos ARB deben ser ficticios.

---

# 22. Pseudo-localización

## 22.1 Expandida

```text
Settings
→ [Šééţţïñğš !!!]
```

Añadir:

- 30–40% de longitud;
- caracteres acentuados;
- delimitadores.

## 22.2 Pseudo-RTL

Debe detectar:

- alineación;
- orden;
- navegación;
- iconos direccionales;
- composición bidireccional.

---

# 23. Expansión de texto

Diseñar para:

```text
+35% de longitud
```

Alemán puede requerir más.

Reglas:

- evitar widths fijos;
- usar `Flexible`;
- usar `Expanded`;
- permitir multiline;
- no reducir fuente automáticamente;
- no truncar acciones críticas;
- probar Dynamic Type.

---

# 24. RTL

Usar:

```dart
EdgeInsetsDirectional.only(
  start: 16,
  end: 12,
)
```

No:

```dart
EdgeInsets.only(
  left: 16,
  right: 12,
)
```

Usar:

```dart
AlignmentDirectional.centerStart
```

Iconos que normalmente se reflejan:

- back;
- forward;
- reply;
- navegación secuencial.

No reflejar:

- play;
- pause;
- search;
- camera;
- logos;
- clock;
- check.

RASD debe usar inicio y final lógicos.

---

# 25. Fuentes y scripts

La familia tipográfica debe soportar:

- latín;
- diacríticos;
- árabe;
- CJK;
- coreano;
- devanagari;
- emojis;
- pesos requeridos.

Definir fallback por script.

No distribuir fuentes sin licencia.

---

# 26. User-generated content

- localizar controles alrededor del contenido;
- no traducir mensajes automáticamente sin consentimiento;
- ofrecer “Traducir”;
- indicar idioma detectado;
- permitir “Ver original”;
- advertir que la traducción puede contener errores.

---

# 27. Accesibilidad

Localizar:

- labels;
- hints;
- values;
- states;
- actions;
- announcements.

Ejemplo:

```dart
Semantics(
  label: context.l10n.chatSendMessageSemantics,
  button: true,
  child: child,
)
```

Probar VoiceOver/TalkBack con:

- cambio de idioma;
- RTL;
- números;
- emojis;
- RASD;
- Utility Deck;
- dados;
- timers;
- composer.

---

# 28. Performance

`gen-l10n` produce acceso estático y tipado.

Evitar:

- cargar JSON en cada widget;
- parsear catálogos repetidamente;
- traducir UI por red;
- reconstruir toda la app sin necesidad.

El cambio de locale no debe:

- perder navegación;
- borrar drafts;
- reiniciar media;
- perder scroll;
- detener sesiones.

---

# 29. Testing

## 29.1 Unit

- locale resolution;
- fallback;
- preferences;
- dates;
- currency;
- plurals;
- select;
- RTL detection;
- glossary validation.

## 29.2 Widget

1. inglés;
2. español;
3. es_MX;
4. pt_BR;
5. alemán;
6. francés;
7. locale desconocido;
8. cambio runtime;
9. plural 0;
10. plural 1;
11. plural many;
12. placeholder;
13. long text;
14. RTL;
15. semantics;
16. RASD;
17. Utility Deck;
18. modals;
19. errors;
20. onboarding.

## 29.3 Golden

Resoluciones:

```text
320×568
360×640
390×844
430×932
600×960
768×1024
```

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

---

# 30. CI

Pipeline:

```bash
flutter pub get
flutter gen-l10n
dart format --output=none --set-exit-if-changed .
flutter analyze
flutter test
```

CI debe fallar si:

- falta traducción requerida;
- ARB no parsea;
- placeholder difiere;
- metadata falta;
- key huérfana;
- key duplicada;
- ICU inválido;
- glossary prohibido;
- string hardcoded nuevo;
- untranslated report no está vacío en release.

---

# 31. Detector de strings hardcoded

Buscar:

- `Text('...')`;
- `Tooltip(message: '...')`;
- `Semantics(label: '...')`;
- `SnackBar(content: Text('...'))`;
- dialogs;
- errors;
- labels.

Excepciones:

- debug;
- tests;
- IDs;
- logs;
- nombres de marca aprobados.

---

# 32. Auditoría automática

```text
RGLS001 — UI string is hardcoded.
RGLS002 — Localization key lacks description.
RGLS003 — Placeholder metadata is incomplete.
RGLS004 — Placeholder mismatch between locales.
RGLS005 — ICU message is invalid.
RGLS006 — Translation is missing.
RGLS007 — Locale fallback is undefined.
RGLS008 — Date or number is manually formatted.
RGLS009 — Left/right API used in RTL-capable UI.
RGLS010 — String concatenation violates localization.
RGLS011 — Brand glossary violation.
RGLS012 — AI translation lacks review status.
RGLS013 — Sensitive content sent to translation AI.
RGLS014 — Fixed-width UI fails expansion test.
RGLS015 — Semantics text is not localized.
RGLS016 — Backend returns final localized error text.
RGLS017 — Locale inferred as timezone.
RGLS018 — Currency inferred only from language.
RGLS019 — Translation state is not release-approved.
RGLS020 — Pseudo-localization tests are missing.
```

---

# 33. Analytics

Permitido:

- locale activo;
- locale del sistema;
- selector utilizado;
- fallback;
- key faltante;
- overflow por locale;
- crash por locale.

Prohibido:

- texto privado;
- traducciones de mensajes;
- contenido generado por usuario;
- prompts;
- reportes.

---

# 34. Release y rollback

Fases:

```text
Draft
→ Internal
→ Beta
→ 10%
→ 50%
→ 100%
```

Antes de 100%:

- 100% keys críticas;
- 0 ICU errors;
- 0 placeholder mismatches;
- QA lingüístico;
- screenshots;
- accessibility;
- crash-free;
- feedback positivo.

Feature flags:

```yaml
locale_en_enabled: true
locale_es_enabled: true
locale_es_mx_enabled: true
locale_pt_br_enabled: true
locale_de_enabled: true
locale_fr_enabled: true
locale_ar_enabled: false
```

Un locale puede desactivarse sin eliminar archivos.

---

# 35. Versionado y deprecación

Cambiar el significado de una key requiere una nueva key.

Ejemplo:

```yaml
deprecated:
  key: oldHomeWelcome
  replacement: homeReturningUserGreeting
  remove_after: 2026-10-01
```

La versión del catálogo debe relacionarse con:

- app version;
- content version;
- glossary version.

---

# 36. Workflow

```text
Product writes source
→ Content Design reviews
→ Metadata completed
→ ARB validated
→ AI draft optional
→ Human translation
→ Automated checks
→ Linguistic QA
→ Product review
→ Screenshots
→ Release
```

Responsabilidades:

- Product: intención y riesgo.
- Content Design: source copy y tono.
- Localization: traducción y glossary.
- Engineering: implementación y formatters.
- QA: interacción y screenshots.
- Trust & Safety: contenido sensible.

---

# 37. Social/Roleplay-specific localization

## 37.1 Dados

Mantener:

```text
d4
d6
d8
d10
d12
d20
d100
```

Localizar:

- roll;
- result;
- modifier;
- critical;
- reroll.

## 37.2 Moneda

No asumir “águila” globalmente.

Preferir equivalentes comprensibles:

```text
heads / tails
cara / cruz
```

## 37.3 Piedra, papel o tijera

Localizar nombre, orden y copy de resultado.

## 37.4 Random timer

Localizar:

- mínimo;
- máximo;
- rango;
- segundos;
- minutos;
- aleatorizar;
- iniciar;
- pausar;
- reiniciar.

---

# 38. Ejemplo ARB completo

## app_en.arb

```json
{
  "@@locale": "en",

  "appName": "Rolu",
  "@appName": {
    "description": "Official product name. Never translate."
  },

  "homeTitle": "Home",
  "@homeTitle": {
    "description": "Title of the main Home destination."
  },

  "chatComposerPlaceholder": "Write a message…",
  "@chatComposerPlaceholder": {
    "description": "Placeholder in the Adaptive Superellipse Dock composer."
  },

  "chatSendMessageSemantics": "Send message",
  "@chatSendMessageSemantics": {
    "description": "Accessibility label for the send button."
  },

  "chatTypingIndicator": "{username} is typing…",
  "@chatTypingIndicator": {
    "description": "Typing indicator shown in chat.",
    "placeholders": {
      "username": {
        "type": "String",
        "example": "Alex"
      }
    }
  },

  "communityMemberCount": "{count, plural, =0{No members} =1{1 member} other{{count} members}}",
  "@communityMemberCount": {
    "description": "Number of members in a community.",
    "placeholders": {
      "count": {
        "type": "int",
        "example": "128"
      }
    }
  },

  "roleplayRollDie": "Roll {die}",
  "@roleplayRollDie": {
    "description": "Action to roll a roleplay die.",
    "placeholders": {
      "die": {
        "type": "String",
        "example": "d20"
      }
    }
  },

  "roleplayDiceResult": "You rolled {result}",
  "@roleplayDiceResult": {
    "description": "Result after a roleplay die roll.",
    "placeholders": {
      "result": {
        "type": "int",
        "example": "20"
      }
    }
  },

  "settingsLanguageTitle": "Language",
  "@settingsLanguageTitle": {
    "description": "Title of language preferences."
  },

  "settingsUseDeviceLanguage": "Use device language",
  "@settingsUseDeviceLanguage": {
    "description": "Option that follows the operating system locale."
  },

  "errorNetworkUnavailableMessage": "We couldn't connect. Check your connection and try again.",
  "@errorNetworkUnavailableMessage": {
    "description": "Safe user-facing network error."
  }
}
```

## app_es_MX.arb

```json
{
  "@@locale": "es_MX",

  "appName": "Rolu",
  "homeTitle": "Inicio",
  "chatComposerPlaceholder": "Escribe un mensaje…",
  "chatSendMessageSemantics": "Enviar mensaje",
  "chatTypingIndicator": "{username} está escribiendo…",
  "communityMemberCount": "{count, plural, =0{Sin miembros} =1{1 miembro} other{{count} miembros}}",
  "roleplayRollDie": "Lanzar {die}",
  "roleplayDiceResult": "Sacaste {result}",
  "settingsLanguageTitle": "Idioma",
  "settingsUseDeviceLanguage": "Usar el idioma del dispositivo",
  "errorNetworkUnavailableMessage": "No pudimos conectarnos. Revisa tu conexión e inténtalo de nuevo."
}
```

---

# 39. QA checklist por locale

- Home cabe;
- navbar cabe;
- composer cabe;
- multiline funciona;
- modal cabe;
- botones no truncan;
- seguridad está completa;
- plurales son correctos;
- fechas son correctas;
- hora es correcta;
- moneda es correcta;
- links funcionan;
- semantics;
- text scale;
- Liquid Glass es legible;
- superellipse no corta texto;
- Utility Deck cabe;
- Rive labels coinciden;
- screenshots aprobados.

---

# 40. Definition of Done

```yaml
installation:
  flutter_localizations: pass
  intl: pass
  gen_l10n: pass
  arb: pass

architecture:
  locale_controller: pass
  fallback: pass
  formatters: pass
  glossary: pass

content:
  metadata: pass
  placeholders: pass
  plurals: pass
  terminology: pass

accessibility:
  semantics: pass
  dynamic_type: pass
  rtl: pass

quality:
  hardcoded_strings: 0
  missing_critical_translations: 0
  icu_errors: 0
  placeholder_mismatches: 0
  tests: pass
  screenshots: pass

operations:
  ci: pass
  analytics_privacy: pass
  rollout: pass
  rollback: pass
```

---

# 41. Criterios de aceptación

Una implementación cumple cuando:

1. usa el stack oficial;
2. genera código;
3. no usa strings hardcoded;
4. cada key tiene contexto;
5. placeholders coinciden;
6. plurales usan ICU;
7. fechas usan locale;
8. monedas usan currency code;
9. locale no se confunde con timezone;
10. RTL funciona;
11. properties direccionales se usan;
12. screen reader está localizado;
13. pseudo-localización pasa;
14. expansión pasa;
15. AI translation tiene revisión;
16. contenido sensible tiene revisión especializada;
17. fallback funciona;
18. cambio de idioma no pierde estado;
19. CI valida;
20. release puede revertirse.

---

# 42. Criterios de rechazo

Rechazar si:

- usa `Map<String, String>` manual;
- muestra keys;
- concatena frases;
- hardcodea fechas;
- hardcodea monedas;
- infiere timezone del idioma;
- infiere moneda solo del idioma;
- usa left/right en UI global;
- no tiene pseudo-locale;
- no tiene glossary;
- AI publica automáticamente;
- placeholders se alteran;
- copy legal no revisado;
- strings del backend llegan como copy final fijo;
- semantics están en un solo idioma;
- alemán desborda;
- RTL rompe navegación;
- no existe fallback.

---

# 43. Prompt operativo para IA

```text
Actúa como custodio del Rolu Global Localization System.

Implementa Flutter localization mediante:
- flutter_localizations;
- gen-l10n;
- ARB;
- intl.

Usa:
- AppLocalizations;
- getters type-safe;
- ICU plurals;
- ICU select;
- placeholders tipados;
- metadata completa;
- locale-aware dates, times, numbers and currency;
- Directional APIs para RTL;
- fallback;
- pseudo-localization;
- CI.

No:
- hardcodees strings UI;
- concatenes frases;
- formatees fechas manualmente;
- formatees moneda manualmente;
- infieras timezone del locale;
- infieras moneda solo del idioma;
- muestres keys;
- envíes contenido privado a servicios externos;
- publiques copy sensible generado por AI sin revisión.

Idiomas iniciales:
en, es, es_MX, pt_BR, de, fr.

Para cada string:
1. crea key semántica;
2. añade source al template ARB;
3. añade metadata;
4. añade placeholders;
5. añade traducciones;
6. ejecuta gen-l10n;
7. reemplaza el literal;
8. añade pruebas;
9. valida expansión;
10. valida RTL si aplica.

Devuelve:
- archivos modificados;
- claves;
- ARB;
- código Flutter;
- pluralización;
- formatos;
- accesibilidad;
- tests;
- riesgos;
- estado de traducción.
```

---

# 44. Formato de salida para agentes

```yaml
localization_change:
  feature:
  source_locale:
  target_locales:

  message:
    key:
    source:
    description:
    risk_level:

  placeholders:
    - name:
      type:
      example:

  icu:
    plural:
    select:
    valid:

  translations:
    en:
    es:
    es_MX:
    pt_BR:
    de:
    fr:

  implementation:
    arb_files:
    generated_api:
    flutter_usage:
    formatter:

  layout:
    expansion_checked:
    rtl_checked:
    dynamic_type_checked:

  accessibility:
    semantics_localized:
    screen_reader_checked:

  quality:
    glossary_checked:
    ai_assisted:
    human_review_status:
    tests:

  compliance:
    no_hardcoded_string:
    placeholder_parity:
    fallback_defined:
```

---

# 45. Roadmap técnico

## RGLS-001 — Foundation

- instalar paquetes;
- configurar pubspec;
- configurar l10n.yaml;
- crear template.

## RGLS-002 — Core locales

- en;
- es;
- es_MX;
- pt_BR;
- de;
- fr.

## RGLS-003 — App integration

- delegates;
- supported locales;
- controller;
- persistence.

## RGLS-004 — Formatters

- dates;
- times;
- numbers;
- currency;
- relative time.

## RGLS-005 — Migration

- extraer strings;
- reemplazar hardcoded;
- errors;
- semantics.

## RGLS-006 — QA

- pseudo;
- expansion;
- golden;
- screenshots.

## RGLS-007 — RTL

- directional APIs;
- Arabic readiness;
- bidi.

## RGLS-008 — Translation operations

- glossary;
- translation memory;
- statuses;
- AI assistance.

## RGLS-009 — CI

- validators;
- hardcoded detector;
- untranslated report.

## RGLS-010 — Production rollout

- feature flags;
- beta;
- analytics;
- rollback.

---

# 46. Referencias oficiales

- Flutter Internationalization:
  https://docs.flutter.dev/ui/internationalization

- Flutter gen-l10n source generation:
  https://docs.flutter.dev/release/breaking-changes/flutter-generate-i10n-source

- intl package:
  https://pub.dev/packages/intl

---

# 47. Decisión final

> **Rolu utilizará `flutter_localizations + gen-l10n + ARB + intl` como sistema canónico de internacionalización.**

La traducción será:

- type-safe;
- contextual;
- plural-aware;
- locale-aware;
- RTL-ready;
- accesible;
- auditable;
- compatible con AI assistance;
- revisada según riesgo;
- preparada para crecimiento global.

```text
No escribir texto para una pantalla.
Escribir intención para todos los idiomas.
```

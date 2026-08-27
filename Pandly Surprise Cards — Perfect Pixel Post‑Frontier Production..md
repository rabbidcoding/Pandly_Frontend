---
name: recreate-pandly-surprise-cards
description: "Recrear, implementar, refactorizar, auditar y validar con fidelidad visual medible el deck de tres tarjetas sorpresa de Pandly en Flutter: “Chat sorpresa”, “Voz sorpresa” y “Carta errante”, con superficies azul/verde/ciruela, Pandlys de rostro y ojos vacíos, resplandor Soft Cyberpunk, Bento/Material 3 Expressive, circuitos, waveform y carta sobre hoja. Usar cuando se pida reproducir la captura canónica, llevarla a código, hacerla responsive, corregir diferencias perfect-pixel, crear goldens, ejecutar pixel-diff, integrar sus tokens/assets o revisar que no se haya reintroducido Liquid Glass."
---

# Recrear las tarjetas sorpresa de Pandly

## Objetivo

Reproducir la referencia canónica como UI real, accesible, responsive y verificable. Tratar “perfect pixel” como un contrato medido en un entorno golden fijado, no como una impresión subjetiva.

Usar como autoridades:

- `assets/pandly-surprise-cards-reference.png`: composición visual final.
- `assets/pandly-face-master-blank-eyes.png`: identidad geométrica del rostro.
- `references/visual-spec.md`: geometría, color, tipografía, capas y assets.
- `references/flutter-contract.md`: API, arquitectura, accesibilidad, rendimiento y pruebas.
- `scripts/visual_diff.py`: comparación determinista entre referencia y render.

## Reglas no negociables

1. Inspeccionar visualmente ambos assets antes de diseñar o modificar código.
2. Mantener el nombre **Pandly** y el copy exacto del golden `es-MX`.
3. Mantener solo rostros Pandly en esta variante: dos azules, dos verdes y uno ciruela. No añadir cuerpos.
4. Mantener vacíos y blancos los centros de los ojos. No añadir pupilas, iris, pestañas, gafas ni ojos negros.
5. Construir texto, controles, tarjetas y semantics como UI real. No publicar la captura completa como un `Image`.
6. Usar el PNG de referencia solo como autoridad visual y overlay de depuración.
7. Usar assets rasterizados para el personaje, la carta, la hoja y detalles ilustrativos cuya fidelidad no sea razonable con primitivas.
8. Prohibir Liquid Glass: sin `BackdropFilter`, refracción, transparencia de fondo, blur del contenido subyacente ni bordes espectrales.
9. Mantener superficies opacas, mate y oscuras; reservar el blur para halos emisivos externos o sombras precalculables.
10. No introducir colores, radios, sombras, espaciados, tipografías o motion fuera del Design System.
11. No afirmar “perfect pixel” sin un golden canónico y un reporte verde de `visual_diff.py`.
12. No degradar accesibilidad, localización, rendimiento o interacción para mejorar una captura.

## Seleccionar el modo

### Implementar

Inspeccionar el repositorio, `AGENTS.md`, Design System, assets, fuentes, goldens y cambios del usuario. Integrar el corte mínimo en `pandly_design_system` o en la ubicación equivalente existente. No reorganizar el proyecto sin necesidad.

### Refinar

Capturar primero el estado actual en el viewport canónico. Compararlo con la referencia y corregir una familia de diferencias por iteración:

1. encuadre y bounds;
2. superelipses y paneles interiores;
3. tipografía y baseline;
4. assets y escala;
5. color y luminancia;
6. glow, sombras y circuitos;
7. detalles de interacción.

Volver a renderizar y medir después de cada familia. No cambiar varias familias a ciegas.

### Auditar

Reunir evidencia y reportar diferencias con coordenadas, magnitud y severidad. No modificar código cuando la solicitud sea solo revisar o diagnosticar.

### Adaptar a otro viewport

Preservar primero el golden de `2048 × 703`. Después adaptar:

- usar escalado uniforme para una reproducción tipo showcase;
- usar carrusel horizontal/PageView en móvil cuando el ancho no permita tres tarjetas legibles;
- mantener la relación de aspecto y los component tokens;
- no aplastar, estirar ni recortar personajes, copy o props;
- no considerar una adaptación responsive como reemplazo del golden canónico.

## Flujo obligatorio

### 1. Fijar la línea base

1. Leer completamente `references/visual-spec.md`.
2. Leer completamente `references/flutter-contract.md`.
3. Verificar el hash y las dimensiones del asset canónico.
4. Capturar el render actual a `2048 × 703`, DPR `1.0`, locale `es-MX`, escala de texto `1.0` y fuentes deterministas.
5. Ejecutar:

```bash
python3 <skill-dir>/scripts/visual_diff.py \
  --reference <skill-dir>/assets/pandly-surprise-cards-reference.png \
  --candidate <render.png> \
  --out-dir <diff-output>
```

Conservar el JSON, heatmap y overlay como evidencia local de la iteración.

### 2. Separar las capas

Implementar de atrás hacia delante:

1. campo Graphite;
2. sombra ambiental de cada tarjeta;
3. superelipse opaca;
4. glow exterior por categoría;
5. panel topográfico interior;
6. título, chip y menú;
7. circuitos y nodos;
8. assets Pandly y props;
9. waveform/partículas Ember;
10. indicador activo central;
11. capa interactiva y semantics.

No usar una captura aplanada para resolver estas capas.

### 3. Construir desde tokens

Crear o reutilizar:

- primitives de color y opacidad;
- semantic tokens de superficie, contenido, glow y selección;
- component tokens de card, chip, menú, circuito y assets;
- componentes tipados, no combinaciones booleanas.

Mantener una sola fuente de verdad. Prohibir `Color(0xFF...)`, `EdgeInsets`, `TextStyle`, `BoxShadow` o duraciones arbitrarias fuera del paquete de Design System.

### 4. Integrar assets

Usar el rostro maestro como identidad, no como inspiración libre:

- conservar silueta, orejas, mejillas, hocico, nariz y boca;
- recolorear únicamente regiones previstas por la variante;
- preservar blanco cálido y ojos vacíos;
- mantener escala y recorte descritos en la especificación;
- excluir los assets decorativos de semantics;
- proporcionar resolución suficiente para DPR `1`, `2` y `3`.

Si faltan layers editables para alcanzar la fidelidad exigida, detener la afirmación de “perfect pixel”, enumerar el asset faltante y continuar solo con aprobación explícita de una aproximación.

### 5. Implementar interacción sin alterar el frame

Mantener el frame de reposo idéntico al golden. Añadir interacción solamente después de lograr paridad estática.

- Hacer toda la tarjeta accionable.
- Mantener el menú como acción separada.
- Usar spring physics tokenizadas para press/selection si se solicita motion.
- No usar una duración arbitraria como física.
- Mantener glow estático cacheable en reposo.
- Respetar reduce motion.

### 6. Validar

Ejecutar como mínimo:

```bash
dart format --output=none --set-exit-if-changed .
dart analyze --fatal-infos
flutter test
```

Añadir:

- widget tests de copy, callbacks y semantics;
- golden canónico;
- goldens light/dark/high contrast cuando apliquen;
- matriz LTR/RTL y texto `100/150/200%`;
- iOS/Android y low/mid/high device tier;
- perfil 60/120 Hz;
- pixel-diff contra el asset canónico.

## Gates perfect-pixel

Bloquear la entrega si ocurre cualquiera:

- resolución canónica distinta de `2048 × 703`;
- card, título, chip, menú, personaje o prop con delta de bounds mayor a `1 px`;
- baseline o tracking visible con delta mayor a `1 px`;
- copy incorrecto, truncado o hardcodeado fuera de l10n;
- centro de ojos alterado;
- personaje, waveform, carta, hoja, circuitos o indicador faltante;
- color usado como único indicador;
- Liquid Glass o transparencia funcional reintroducida;
- assets estirados o decodificados a una resolución inadecuada;
- golden actualizado sin revisión del diff;
- reporte visual por debajo de los thresholds definidos en `visual_diff.py`;
- analyzer con errors, warnings o infos;
- test crítico rojo o blocker de accesibilidad.

## Presupuesto de rendimiento

- Mantener frames dentro del budget en ≥99.5% mid tier y ≥99% low tier.
- Mantener feedback de tap p95 ≤50 ms.
- Evitar `saveLayer`, blur full-screen, clips/opacidades anidados y shaders que repinten en reposo.
- Envolver cada tarjeta estable en `RepaintBoundary`.
- Mantener `CustomPainter.shouldRepaint` preciso.
- Precargar assets visibles y decodificarlos al tamaño de render.
- Congelar capas decorativas estáticas hasta interacción.

## Entrega

Entregar:

1. resultado visible;
2. archivos modificados;
3. comandos y pruebas ejecutados;
4. reporte de visual-diff con métricas;
5. diferencias residuales localizadas;
6. matriz no ejecutada y motivo;
7. un único siguiente paso de mayor valor.

No declarar producción ni 100/100 si falta evidencia en dispositivo, accesibilidad, rendimiento o golden.

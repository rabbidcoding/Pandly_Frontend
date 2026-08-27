# Contrato Flutter ↔ Rive para Pandly

## API estable

- Runtime asset: `assets/rive/pandly_reactive_face.riv`
- Static fallback: `assets/images/pandly_face_master_blank_eyes.png`
- Artboard: `PandlyReactiveFace`
- State Machine: `PandlyFaceSM`
- View Model: `PandlyFaceVM`
- Integración: Data Binding
- Renderer preferido: `Factory.rive`

Los nombres y rangos de `MANIFEST.json` son API pública. Un cambio incompatible requiere nueva versión del contrato.

## Invariante visual

El `.riv` debe mostrar dos cavidades ovaladas marfil completamente vacías. Flutter no envía estado de ojos ni expone propiedades de gaze, pupil o blink. `lookX/lookY` significan parallax del rostro completo.

## Inicialización

Inicializa el runtime antes del primer uso:

```dart
WidgetsFlutterBinding.ensureInitialized();
await RiveNative.init();
```

Fija la versión verificada de `rive` en el lockfile y revisa sus notas de migración antes de cada release.

## Normalización táctil

La cámara no participa. Convierte la posición local dentro del rectángulo real del artboard:

```text
lookX  = clamp((x / activeFaceWidth)  * 2 - 1, -1, 1)
lookY  = clamp((y / activeFaceHeight) * 2 - 1, -1, 1)
pressX = lookX
pressY = lookY
```

Con `Fit.contain`, elimina primero el letterbox del cálculo. Ignora o limita posiciones fuera del artboard.

- `PointerDown`: `isTouching=true`; inicia `pressAmount`.
- `PointerMove`: actualiza el último objetivo como máximo una vez por frame.
- `PointerUp`: `isTouching=false`; `pressAmount=0`.
- `PointerCancel`: mismo estado seguro que `PointerUp`.
- pérdida de foco/background/dispose: fuerza neutral.

Actualiza propiedades del View Model sin reconstruir el árbol Flutter por cada movimiento.

## Gesture arena

Dentro de un feed:

- una pulsación breve activa la reacción;
- al superar el slop de scroll, cede al scroll y cancela la presión;
- no bloquea back-swipe, navegación, selección ni accesibilidad;
- multitouch usa un único pointer primario determinista y cancela de forma segura al perderlo.

## Motion y accesibilidad

Escribe `reduceMotion=true` cuando lo solicite el sistema o la preferencia interna. El fallback reducido permite una traslación máxima de 2 px o un cambio estático de presión, sin rotación, lag, squash ni idle continuo.

El rostro es decorativo salvo que comunique estado o active una acción:

- decorativo: excluir de semántica;
- accionable: envolver en control Flutter semántico con nombre, rol, foco, activación por tecnologías asistivas y objetivo mínimo de 48 dp.

No hay texto incrustado; los labels accesibles viven en Flutter y pasan por localización.

## Ciclo de vida

- Pausa al salir de viewport, perder foco o entrar a background.
- Libera View Model, controller y file en orden inverso.
- Reutiliza loaders cuando el runtime lo recomiende.
- Permite que la máquina quede settled.
- Mide antes de adoptar panel/shared texture para múltiples instancias.

## Rendimiento

Presupuesto para una cara visible:

- respuesta visual ≤1 frame;
- p95 UI/raster dentro del presupuesto del refresh rate;
- asset local, sin carga de red;
- fallback estático inmediato ante error;
- cero texturas full-canvas de autoría sin uso;
- cero asignaciones evitables por `PointerMove`;
- cero logs o telemetría por frame.

Prueba iPhone soportado de gama media, iPhone ProMotion, Android 60 Hz de gama media y Android de alta densidad con el renderer elegido.

## Error y fallback

Modela `loading`, `loaded` y `failed`. Ante fallo:

1. muestra el PNG master sin ojos;
2. emite un evento sanitizado;
3. no bloquea la pantalla;
4. no reintenta en loop.

El fallback debe ser visualmente compatible y mantener vacías ambas cavidades.

## Telemetría permitida

Eventos de baja cardinalidad:

- `pandly_face_load_result`: `success|fallback|error`, duración y versión;
- `pandly_face_interaction_start`: tipo de entrada agregado;
- `pandly_face_interaction_end`: duración bucketizada y motivo `up|cancel|scroll|background`;
- `pandly_face_render_health`: frames agregados en sesiones muestreadas;
- `pandly_face_visual_invariant_failure`: solo en QA/internal, booleano y versión de asset, sin captura.

Prohibido:

- coordenadas o trayectorias crudas;
- secuencias por frame;
- imágenes de pantalla;
- biometría;
- payloads de excepción sin sanitizar.

KPIs iniciales:

- load success ≥99.95%;
- fallback <0.05%;
- crash-free sessions ≥99.95%;
- ANR-free sessions ≥99.9%;
- p95 de respuesta dentro de un frame en dispositivos objetivo;
- 0 fugas tras navegación repetida;
- 0 frames con contenido ocular prohibido en QA visual automatizado.

Revisa los umbrales con datos reales segmentados por OS, dispositivo, refresh rate, renderer y versión de asset.


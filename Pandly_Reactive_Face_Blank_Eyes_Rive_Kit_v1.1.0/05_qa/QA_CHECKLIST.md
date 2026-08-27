# QA de producción

## Identidad visual

- [x] El master contiene exactamente dos cavidades ovaladas marfil vacías.
- [x] Pupilas = 0.
- [x] Iris = 0.
- [x] Catchlights/reflejos oculares = 0.
- [x] Globos oculares negros = 0.
- [x] Párpados, pestañas y cejas = 0.
- [x] Capas con nombres prohibidos = 0.
- [x] Referencias de reacciones/parallax mantienen las cavidades vacías.
- [ ] Comparación visual humana del `.riv` contra el master a 1×, 2× y 3×.
- [ ] Captura automatizada de todos los estados y blends confirma cero contenido ocular.

## Assets

- [x] Master `1254 × 1254`, RGBA y transparente.
- [x] Nueve capas `1254 × 1254`, RGBA y transparentes.
- [x] Cada capa posee píxeles visibles.
- [x] No hay chroma verde dominante en píxeles visibles.
- [x] No hay stickers, cuerpo, texto, dedos, cursor ni escenario.
- [x] Convención anatómica y registro documentados.
- [x] Preview reconstruido desde las nueve capas y el manifiesto.
- [ ] Vectorizar/cortar bitmaps antes del export.
- [ ] Excluir master y referencias del runtime.

## Rig e interacción

- [ ] `lookX/lookY` mueve solo el rostro completo; no existe gaze independiente.
- [ ] Cavidades fijadas a `face_plane` y sin drift local.
- [ ] Pointer cancel/exit/background vuelve a neutral.
- [ ] Tap durante release retoma control inmediatamente.
- [ ] Reacciones 0–4 verificadas.
- [ ] Happy y surprise no introducen ojos ni blink.
- [ ] 2.5D perceptible y restringido.
- [ ] Estado idle puede quedar settled.
- [ ] Ningún salto al cruzar ejes o cambiar región presionada.

## Accesibilidad

- [ ] `reduceMotion` elimina rotación, lag, squash y idle.
- [ ] Respuesta reducida funcional sin flashes ni pulsos.
- [ ] Semántica decorativa/accionable decidida explícitamente.
- [ ] Si es accionable: objetivo ≥48 dp y operación asistiva validada.
- [ ] Contraste correcto sobre fondos de producción.

## Flutter

- [ ] Data Binding; sin contrato legacy paralelo.
- [ ] Inicialización antes del primer uso.
- [ ] Loading/failed/fallback implementados.
- [ ] Fallback mantiene las cavidades vacías.
- [ ] Coalescing a máximo una escritura por frame.
- [ ] Gesture arena con scroll/back-swipe validada.
- [ ] Recursos liberados; navegación repetida sin fuga.
- [ ] iOS/Android reales y renderer elegido validados.

## Telemetría y privacidad

- [ ] Éxito/fallo de carga medido.
- [ ] Salud de render muestreada.
- [ ] Sin coordenadas, trayectorias ni eventos por frame.
- [ ] Sin cámara, biometría ni contenido de pantalla.
- [ ] Errores sanitizados y de baja cardinalidad.

## Gate

No aprobar el `.riv` si una casilla pendiente afecta identidad, contenido ocular, interacción, accesibilidad, rendimiento, privacidad, lifecycle o fallback.

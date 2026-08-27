# Pandly Reactive Face — Blank Ocular Insets Rive Authoring Kit v1.1.0

Kit de autoría para crear en Rive el rostro reactivo de Pandly. El rostro sigue el dedo mediante parallax y responde a tap, presión y liberación. No usa cámara, face tracking, biometría, micrófono ni movimiento del dispositivo.

## Regla visual innegociable

El personaje conserva dos cavidades ovaladas marfil completamente vacías, como en la referencia entregada:

- cero pupilas;
- cero iris;
- cero brillos o catchlights;
- cero globos oculares negros;
- cero párpados, pestañas o cejas;
- cero líneas o marcas dentro de los óvalos.

`lookX` y `lookY` mueven el rostro completo en parallax. No existe un sistema de mirada independiente.

## Contenido

- `01_master/pandly_face_master_blank_eyes_v1.1.0.png`: master aprobado con transparencia.
- `02_layers/`: nueve PNG RGBA de autoría, sin capas de pupilas ni párpados.
- `03_reference/`: objetivos visuales de reacción y profundidad, siempre con cavidades vacías.
- `04_rive/MANIFEST.json`: orden, registro, pivotes y API de Data Binding.
- `04_rive/RIVE_AGENT_PROMPT.md`: prompt listo para el AI Agent de Rive.
- `04_rive/FLUTTER_CONTRACT.md`: contrato de integración, accesibilidad, rendimiento y telemetría.
- `04_rive/OFFICIAL_SOURCES.md`: fuentes oficiales utilizadas.
- `05_qa/QA_CHECKLIST.md`: gates de producción.
- `05_qa/validate_assets.py`: validación repetible del paquete.
- `05_qa/render_layer_preview.py` y `reconstructed_layers_preview.png`: reconstrucción determinista del stack por manifiesto.
- `05_qa/asset_report.json`: resultado de la validación.
- `SHA256SUMS.txt`: integridad de los archivos.

## Convención izquierda/derecha

`left` y `right` indican siempre el lado anatómico del personaje:

- `left` del panda aparece a la derecha del espectador.
- `right` del panda aparece a la izquierda del espectador.

## Flujo en Rive

1. Crea un artboard transparente `1254 × 1254` llamado `PandlyReactiveFace`.
2. Importa el master como referencia bloqueada; exclúyelo del export final.
3. Adjunta `02_layers/`, `MANIFEST.json` y `RIVE_AGENT_PROMPT.md` al AI Agent.
4. Aplica a cada pieza la transformación `source_bbox → target_bbox` del manifiesto.
5. Reconstruye formas y meshes nativos; conserva las cavidades marfil vacías como parte visual del rostro.
6. Implementa `PandlyFaceVM` y `PandlyFaceSM` con los nombres exactos.
7. Exporta el `.riv`, integra mediante Data Binding y completa todos los gates de QA.

## Qué se entrega y qué falta

Este ZIP es un kit visual y contractual de autoría listo para construir el asset, no un `.riv` final certificado. La liberación exige:

- revisión visual humana dentro de Rive;
- eliminación o recorte de bitmaps auxiliares;
- pruebas del `.riv` exportado en iOS y Android reales;
- validación de `reduceMotion`, fallback, memoria y rendimiento;
- confirmación automática y visual de que jamás aparecen ojos, pupilas o marcas oscuras en las cavidades.

No envíes las nueve texturas full-canvas dentro del runtime. Vectoriza, recorta o elimina las referencias después de aprobar el rig.

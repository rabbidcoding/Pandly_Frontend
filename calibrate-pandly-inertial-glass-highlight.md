---
name: calibrate-pandly-inertial-glass-highlight
description: Implementar, calibrar, auditar y validar en Flutter y Pandly un destello especular Liquid Glass guiado por la inclinación física del dispositivo. Usar cuando se pida conectar sensors_plus, acelerómetro o giroscopio; fusionar sensores; corregir ejes y orientación; convertir un recorrido máximo de 1.5 mm a píxeles o UV; mover la aberración cromática; reducir consumo; gestionar lifecycle y accesibilidad; o demostrar el resultado en dispositivos físicos.
---

# Calibrate Pandly Inertial Glass Highlight

## Objetivo

Conectar el movimiento físico del teléfono con el centro óptico del destello
especular de Liquid Glass. Producir una respuesta continua, estable y de bajo
costo que recorra como máximo `1.5 mm` sobre el panel al alcanzar la inclinación
de diseño.

Tratar `1.5 mm` como una especificación visual de Pandly, no como una constante
publicada por Apple. No declarar “100/100” por haber compilado: exigir la matriz
de validación física de esta skill.

## Mantener un alcance estricto

Modificar únicamente la adquisición y fusión de movimiento; la calibración; la
conversión a milímetros, píxeles y UV; los uniforms del destello; lifecycle,
degradaciones, instrumentación y pruebas específicas.

No mover por sensores el contorno o posición de la lente, el Dock, los iconos,
el texto, los hitboxes, el blur, la refracción base, el layout ni la selección.

No convertir este refinamiento en una preferencia visual opcional. Integrarlo
como comportamiento propio del cristal cuando el hardware, el lifecycle y las
preferencias de accesibilidad permiten movimiento.

## Clasificar cada afirmación

Etiquetar parámetros y conclusiones durante la implementación:

- `APPLE-DOCUMENTED`: Apple documenta que parte de la iluminación de Liquid
  Glass puede responder al movimiento del dispositivo.
- `PACKAGE-DOCUMENTED`: comportamiento garantizado por `sensors_plus`,
  Flutter o la plataforma.
- `PANDLY-SPEC`: decisión del producto, como el recorrido máximo de `1.5 mm`.
- `PANDLY-CALIBRATED`: semilla de ingeniería pendiente o resultado ajustado en
  dispositivos físicos.
- `MEASURED`: valor obtenido con un protocolo y dispositivo identificados.
- `APPROXIMATION`: sustituto explícito cuando no existen métricas físicas
  confiables.

No presentar valores `PANDLY-SPEC`, `PANDLY-CALIBRATED` o `APPROXIMATION` como
la “fórmula exacta de Apple”.

## Flujo obligatorio

### 1. Inspeccionar antes de editar

Localizar `pubspec.yaml`, toolchain, lockfile, lente, painter o shader; límites
entre vidrio pesado y óptica barata; dueño del estado; lifecycle, accesibilidad,
telemetría, flags técnicos, orientaciones y matriz de dispositivos.

Ejecutar las pruebas y el perfilado existentes antes de cambiar código.
Preservar el Design System, Riverpod, navegación y contratos actuales de
Pandly.

### 2. Integrar `sensors_plus` con compatibilidad comprobada

Consultar la versión estable actual y su changelog. Verificar sus mínimos
contra el proyecto antes de modificar dependencias. No fijar una versión por
memoria ni actualizar Flutter, AGP, Gradle, Kotlin o Java de forma incidental.

Usar las APIs modernas:

```dart
accelerometerEventStream(samplingPeriod: SensorInterval.gameInterval)
gyroscopeEventStream(samplingPeriod: SensorInterval.gameInterval)
```

Evitar los getters de streams obsoletos. Tratar el periodo solicitado como una
preferencia: el hardware y el sistema pueden entregar otra cadencia. Calcular
siempre `dt` desde los timestamps reales.

Usar el acelerómetro sin filtrar por gravedad para estimar inclinación estática.
No sustituirlo por `UserAccelerometerEvent`, porque este intenta retirar la
gravedad. Usar el giroscopio para respuesta rápida y estabilidad entre muestras.

Conectar `onError` a ambos streams. Mantener la aplicación utilizable si falta
uno o ambos sensores.

En iOS:

- añadir `NSMotionUsageDescription` antes de acceder a movimiento;
- escribir una razón honesta, por ejemplo: “Pandly usa el movimiento para que
  los reflejos del cristal respondan a la inclinación del dispositivo”;
- localizar el texto con `InfoPlist.strings`;
- verificar el comportamiento en iOS 12 o el mínimo superior del proyecto.

En Android:

- declarar acelerómetro y giroscopio como hardware opcional con
  `android:required="false"` cuando se usen entradas `<uses-feature>`;
- no solicitar `HIGH_SAMPLING_RATE_SENSORS`: este efecto no necesita superar
  `200 Hz`;
- no inventar permisos de runtime para los sensores de movimiento comunes.

### 3. Aislar la plataforma de la UI

Crear o adaptar contratos equivalentes a:

```dart
abstract interface class MotionSensorSource {
  Stream<TimestampedVector3> accelerometer({
    required Duration samplingPeriod,
  });
  Stream<TimestampedVector3> gyroscope({
    required Duration samplingPeriod,
  });
}

abstract interface class PhysicalDisplayMetricsProvider {
  Future<PhysicalDisplayMetrics> read();
}

enum InertialOpticsState {
  unavailable,
  calibrating,
  active,
  degraded,
  suspended,
}

enum CalibrationQuality {
  physicalCalibrated,
  platformReported,
  referenceApproximation,
}
```

Mantener imports de `sensors_plus` dentro de un adapter. Exponer a la capa
óptica una muestra tipada con inclinación normalizada, desplazamientos en
milímetros y unidades lógicas, calidad de calibración, estado y timestamp.

Permitir inyectar fuentes falsas, reloj y métricas de pantalla en pruebas. Usar
un provider `autoDispose`, controller o servicio con propiedad explícita de las
suscripciones.

### 4. Corregir ejes y orientación

Transformar cada vector del sistema de coordenadas del sensor al sistema de la
pantalla:

```text
v_screen = R_screen_from_sensor · v_sensor
```

En Android, recordar que los ejes del sensor no cambian al rotar la pantalla.
No asumir que la orientación natural del dispositivo siempre es vertical.
Cubrir teléfonos, tablets y plegables.

Centralizar signos, intercambios de ejes y la dirección de la luz virtual en una
sola matriz o configuración tipada. No dispersar negaciones como `-x` por el
painter. Verificar el signo visual en hardware: inclinar a la derecha debe
producir siempre la dirección óptica aprobada, sin depender de la orientación.

Recalibrar la transformación al cambiar la rotación, display, ventana, estado
plegado o sesión después de `resumed`.

### 5. Fusionar acelerómetro y giroscopio

Estimar la dirección de gravedad con un filtro independiente del frame rate.
Para una muestra con intervalo real `dt`:

```text
g_acc  = normalize(lowPass(a_screen, dt))
g_pred = normalize(g_prev - (ω_screen × g_prev) · dt)
β      = 1 - exp(-dt / τ_correction)
g_fused = normalize((1 - β_eff) · g_pred + β_eff · g_acc)
```

Confirmar mediante pruebas el signo de la integración giroscópica para cada
convención de plataforma. No copiarlo sin validar.

Reducir `β_eff` cuando `|a|` se aleje materialmente de la gravedad terrestre:
una sacudida o aceleración lineal no debe parecer una inclinación. Rechazar
muestras con `dt <= 0`, saltos excesivos, timestamps desordenados, valores no
finitos, caída libre, shake, magnitud extrema o datos obsoletos.

Usar `exp(-dt/τ)` o un integrador equivalente. No usar coeficientes por frame
que cambien su comportamiento entre `60`, `90` y `120 Hz`.

Empezar con estas semillas, siempre etiquetadas `PANDLY-CALIBRATED`:

```text
samplingPeriod        = 20 ms solicitado (~50 Hz)
gravityTimeConstant   = 0.18 s
correctionTimeConstant= 0.35 s
maxTilt               = 12°
tiltDeadZone          = 0.35°
```

Ajustarlas únicamente con mediciones. No convertirlas en duraciones fijas de
animación.

### 6. Establecer un neutral estable

Capturar `g0` solo cuando una ventana de muestras indique:

- baja varianza de aceleración;
- baja velocidad angular;
- magnitud de gravedad plausible;
- orientación sin transición.

No usar un temporizador ciego. Mostrar estado `calibrating` y mantener el
destello neutral hasta obtener confianza suficiente.

Recalibrar al primer uso visible, al volver de background y después de cambios
de orientación. Retargetear el neutral suavemente para evitar un salto óptico.
No recalibrar durante una sacudida.

### 7. Convertir inclinación en un vector limitado

Proyectar el cambio de gravedad sobre el plano de pantalla:

```text
r = Pxy(g_fused - g0) / sin(maxTilt)
q = clampMagnitude(applyRadialDeadZone(r), 1)
Δmm = 1.5 · q
```

Aplicar el límite a la magnitud vectorial. Garantizar:

```text
sqrt(Δmm.x² + Δmm.y²) <= 1.5 mm
```

No permitir `1.5 mm` independientes por eje, porque la diagonal llegaría a
aproximadamente `2.12 mm`.

### 8. Convertir milímetros sin afirmar precisión falsa

Cuando existan densidades físicas confiables:

```text
logicalPerMmX = xdpi / (25.4 · devicePixelRatio)
logicalPerMmY = ydpi / (25.4 · devicePixelRatio)

Δlogical = (
  Δmm.x · logicalPerMmX,
  Δmm.y · logicalPerMmY
)
```

No derivar milímetros físicos únicamente de `devicePixelRatio`. Flutter lo
define como píxeles físicos por píxel lógico, no como PPI físico exacto.

Aplicar esta jerarquía:

1. usar una calibración física verificada para modelo y display;
2. usar `xdpi` y `ydpi` reportados por la plataforma, registrando
   `platformReported`;
3. usar la referencia Flutter de `96` píxeles lógicos por pulgada:

```text
1.5 · 96 / 25.4 = 5.6693 logical px
```

Marcar el tercer caso `referenceApproximation`. No llamarlo “1.5 mm exactos”.
En iOS, usar una tabla de modelos mantenida y verificada o una calibración
explícita; si no existe, degradar a la aproximación declarada.

### 9. Dar tactilidad óptica con un resorte

Usar la muestra fusionada como target, no como posición renderizada directa.
Integrar un resorte continuo:

```text
x'' + 2ζωₙx' + ωₙ²(x - target) = 0
```

Usar el mismo modelo vectorial para `x` y `y`. Iniciar con:

```text
naturalFrequency ωₙ = 26 rad/s
dampingRatio ζ      = 0.86
```

Etiquetar ambos como `PANDLY-CALIBRATED`. Integrar con `dt` real, substeps
acotados o solución analítica estable. No implementar `animateTo(220ms)`,
curvas temporizadas ni delays como sustituto de física.

En pantallas de `120 Hz`, actualizar el target con sensores y renderizar el
resorte a vsync. Permitir una predicción giroscópica breve y acotada para evitar
escalones entre muestras; iniciar con un horizonte máximo de `25 ms` y validarlo
en hardware. No extrapolar datos obsoletos.

### 10. Mover solo el centro óptico

Separar:

- `HeavyGlassLayer`: blur, refracción base y contenido cacheable;
- `OpticalResponseLayer`: destello y aberración alimentados por uniforms baratos.

Convertir a UV con el tamaño lógico real de la lente:

```text
Δuv = (
  Δlogical.x / lensWidthLogical,
  Δlogical.y / lensHeightLogical
)
highlightCenter = neutralCenter + Δuv
```

Conservar la aberración alrededor del centro desplazado:

```text
highlightR = highlightCenter + chromaticAxis · aberrationAmount
highlightG = highlightCenter
highlightB = highlightCenter - chromaticAxis · aberrationAmount
```

Aplicar `1.5 mm` al centro especular, no a cada canal RGB. Mantener
`aberrationAmount` independiente y limitado por el shader.

No llamar `setState` sobre todo el Dock por cada muestra. Usar repaint
localizado, `ValueListenable`, uniforms o el mecanismo equivalente existente.
No invalidar el snapshot del vidrio pesado por cambiar el destello.

Detener el ticker cuando el resorte y el target estén dentro de epsilon.
Reactivarlo con la siguiente muestra significativa.

### 11. Gestionar lifecycle, batería y privacidad

Suscribirse solo cuando:

- la app esté `resumed`;
- la lente esté visible y no `offstage`;
- el efecto óptico pueda renderizarse;
- las preferencias del sistema permitan movimiento.

Cancelar, no solo ignorar, streams al pausar, ocultar o disponer. Recrearlos al
reanudar y descartar timestamps de la sesión anterior.

Con `MediaQuery.disableAnimationsOf(context)`, centrar y congelar la contribución
inercial. Aplicar la misma degradación cuando la política de reducción de
transparencia use vidrio estático u opaco.

Procesar todo en el dispositivo. No registrar ni transmitir vectores crudos,
ángulos, timestamps de sensor ni trazas que permitan inferir movimiento del
usuario.

### 12. Degradar sin romper

Aplicar esta política:

| Capacidad | Comportamiento |
|---|---|
| Acelerómetro + giroscopio | Fusión completa |
| Solo acelerómetro | Gravedad con low-pass, respuesta más conservadora |
| Solo giroscopio | No inferir inclinación estática indefinida; volver a neutral |
| Error o ningún sensor | Destello estático neutral |
| Métrica física no confiable | Aproximación de `5.6693` px lógicos |
| Reduced Motion | Destello estático neutral |
| Background u oculto | Suscripciones canceladas |

No impedir la instalación en dispositivos sin giroscopio.

## Estrategia de pruebas

### Pruebas unitarias

Inyectar streams deterministas y cubrir:

- `dt` variable a `60`, `90` y `120 Hz`;
- entrega irregular, timestamps repetidos, invertidos y obsoletos;
- ruido en reposo, inclinación escalón, retorno y cambio de dirección;
- shake, aceleración lineal, caída libre y bias giroscópico;
- sensores ausentes, errores de stream, dispose y resume;
- rotación durante calibración y durante movimiento;
- ausencia de `NaN`, infinitos y overshoot fuera del límite físico.

Verificar matemáticamente:

- neutral igual a desplazamiento cero;
- signos de los ejes;
- magnitud máxima `<= 1.5 mm`;
- diagonal máxima `<= 1.5 mm`;
- conversión anisotrópica con `xdpi != ydpi`;
- fallback igual a `5.6693` px lógicos;
- conversión UV con diferentes tamaños de lente;
- aberración RGB centrada en el mismo desplazamiento.

### Pruebas de integración y render

Usar fuente falsa para demostrar:

- ninguna mutación de layout o hitboxes;
- repaint exclusivo de `OpticalResponseLayer`;
- vidrio pesado cacheado mientras cambia el uniform;
- ticker detenido en reposo y reactivado al cambiar el target;
- suscripciones en cero tras background, ocultamiento y dispose;
- neutral estático con Reduced Motion.

Perfilar en release/profile con Impeller y registrar separadamente UI, raster,
CPU y energía. No validar rendimiento con debug.

### Matriz física obligatoria

Probar como mínimo:

- iPhone de gama base y Pro con `60/120 Hz`;
- Android gama media y alta de al menos dos fabricantes;
- dispositivo cuya orientación natural sea horizontal, si está soportado;
- cuatro rotaciones: portrait up/down y landscape left/right;
- hardware sin giroscopio o una fuente que simule su ausencia.

Usar un jig o inclinómetro para neutral y `±maxTilt` sobre ambos ejes. Medir el
recorrido del centro especular con cámara, regla óptica o dimensiones físicas
del panel verificadas independientemente. No convertir una captura a
milímetros usando solo DPR.

Usar inicialmente estos gates `PANDLY-CALIBRATED`:

| Gate | Criterio |
|---|---|
| Recorrido cardinal | `1.50 ± 0.15 mm` a `maxTilt` |
| Recorrido diagonal | magnitud `<= 1.65 mm` |
| Jitter en reposo | RMS `<= 0.05 mm`, pico a pico `<= 0.15 mm` |
| Drift | `<= 0.10 mm` durante `60 s` |
| Latencia visible | p95 `<= 50 ms` |
| Ejes y rotación | `100%` de casos en la dirección aprobada |
| Estabilidad numérica | cero `NaN`, infinitos o saltos de sesión |
| Frames gama media | `>= 99.5%` dentro del presupuesto |
| Frames gama baja | `>= 99.0%` dentro del presupuesto |
| Batería | regresión `<= 1` punto porcentual en `30 min` controlados |
| Lifecycle | cero eventos procesados después de cancelación |

Guardar dispositivo, SO, refresh rate, build, temperatura, estado de batería,
calidad de calibración y método de medición junto a cada resultado.

## Telemetría y despliegue

Emitir solo agregados de sesión, por ejemplo
`inertial_highlight_session_v1`:

- sensores disponibles;
- calidad de calibración;
- bucket de frecuencia efectiva;
- conteo de muestras descartadas u obsoletas;
- razón de fallback;
- resultado de activación o suspensión.

No incluir ejes ni series temporales crudas.

Desplegar con kill switch técnico y etapas:

```text
internal → beta física → 1% → 5% → 20% → 50% → 100%
```

Detener o revertir ante crashes, regresión de batería, jank, ejes invertidos o
drift fuera de gate. Mantener el comportamiento como parte integral de Liquid
Glass; usar el switch solo para operación y seguridad.

## Definición de terminado

No declarar el refinamiento terminado hasta cumplir todo:

- `sensors_plus` encapsulado y compatible con el toolchain del proyecto;
- privacidad de iOS localizada y hardware Android opcional;
- fusión basada en timestamps, orientación corregida y neutral estable;
- recorrido vectorial limitado a `1.5 mm`;
- calidad física o aproximada expuesta sin afirmaciones engañosas;
- resorte continuo sin duración fija;
- shader moviendo solo el centro óptico;
- caché pesada preservada y lifecycle sin fugas;
- fallbacks, Reduced Motion y dispositivos sin sensor cubiertos;
- pruebas unitarias, integración, perfilado y matriz física aprobadas;
- telemetría agregada y rollout reversible preparados.

Si no pasa la matriz física, informar “implementado, pendiente de calibración”,
no “100/100”.

## Fuentes primarias

Consultar antes de implementar o actualizar:

- [Apple WWDC25: Meet Liquid Glass](https://developer.apple.com/videos/play/wwdc2025/219/)
- [Apple: NSMotionUsageDescription](https://developer.apple.com/documentation/bundleresources/information-property-list/nsmotionusagedescription)
- [sensors_plus en pub.dev](https://pub.dev/packages/sensors_plus)
- [API de accelerometerEventStream](https://pub.dev/documentation/sensors_plus/latest/sensors_plus/accelerometerEventStream.html)
- [API de gyroscopeEventStream](https://pub.dev/documentation/sensors_plus/latest/sensors_plus/gyroscopeEventStream.html)
- [FlutterView.devicePixelRatio](https://api.flutter.dev/flutter/dart-ui/FlutterView/devicePixelRatio.html)
- [Android: Sensors overview](https://developer.android.com/develop/sensors-and-location/sensors/sensors_overview)
- [Android: Motion sensors](https://developer.android.com/develop/sensors-and-location/sensors/sensors_motion)
- [Android: DisplayMetrics](https://developer.android.com/reference/android/util/DisplayMetrics)

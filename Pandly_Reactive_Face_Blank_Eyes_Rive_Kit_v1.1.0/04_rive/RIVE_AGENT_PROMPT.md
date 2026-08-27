# Prompt para Rive AI Agent

Copia desde `BEGIN PROMPT` hasta `END PROMPT` y adjunta:

- `04_rive/MANIFEST.json`
- `01_master/pandly_face_master_blank_eyes_v1.1.0.png`
- la carpeta `02_layers`
- las dos imágenes de `03_reference`

## BEGIN PROMPT

Build a production-quality interactive Rive asset for Pandly from the attached v1.1.0 authoring kit.

Use `04_rive/MANIFEST.json` as the machine-readable source of truth.

### Non-negotiable character invariant

The face has exactly two EMPTY ivory-white oval cavities inside the red facial patches. They are decorative ocular insets, not eyeballs.

Under no circumstance create, infer, draw, reveal, import, animate, or simulate:

- pupils;
- irises;
- catchlights or eye reflections;
- black or colored eyeballs;
- dark marks inside either oval;
- eyelids, eyelashes, eyebrows, blink curves, or closed-eye symbols;
- independent gaze or eye tracking.

This rule applies to every state, blend, deformation, transition, debug view, fallback, and intermediate frame. The empty white ovals must remain visibly blank. If an automatic animation step introduces eye details, delete them before proceeding.

Only the floating red-panda face is allowed. No body, paws, fingers, cursor, stickers, icons, text, props, scenery, speech bubbles, camera behavior, face tracking, biometrics, microphone, or device-motion input.

### 1. Artboard and hierarchy

Create a transparent `1254 × 1254` artboard named `PandlyReactiveFace`.

Import the master as a locked visual reference at reduced opacity and exclude it from the runtime export.

For each authoring layer:

1. map visible pixels from `source_bbox` into `target_bbox`;
2. preserve the anatomical side convention;
3. honor the declared z order;
4. never mirror a layer to compensate for naming;
5. preserve soft premium 2.5D volume and the saturated red/ivory palette.

Create this clean hierarchy:

- `rig_root`
  - `ears_back`
    - `ear_left`
    - `ear_right`
  - `face_plane`
    - `head_underlay`
    - `ocular_inset_left_blank`
    - `ocular_inset_right_blank`
  - `muzzle_plane`
    - optional `muzzle_replace`
    - `nose`
    - `mouth_neutral`
    - `mouth_surprised`

Lock both ocular insets to `face_plane`. They receive no independent controls, clips, joysticks, procedural contents, or visibility swaps.

The blank muzzle already exists in `head_underlay`; keep `muzzle_optional` disabled unless it replaces that volume. Never show both muzzle volumes.

### 2. Production reconstruction

Use the PNGs as authoring references. Rebuild simple elements as native Rive vectors where practical. Use restrained gradients and low-density meshes; keep the smallest vertex count that produces smooth deformation.

Do not ship all full-canvas authoring PNGs as runtime textures. After visual approval, crop, replace, or remove unused bitmaps and the locked master reference.

Do not add details that are absent from the reference. In particular, “improving expressiveness” must never create eyes, blinking, dark ocular content, or gaze.

### 3. Whole-face reactive parallax

`lookX/lookY` represent the pointer target but must drive only the entire head rig:

- face root translation: maximum ±8 px X and ±6 px Y;
- apparent whole-face rotation: maximum ±2.5 degrees;
- ears follow about 70% of root movement with 25–40 ms extra lag;
- muzzle and nose lead the root slightly, remaining below 12 px total offset;
- both blank ocular insets stay attached to the face plane with zero local drift;
- highlights stay attached to their own surfaces.

No gaze, pupil travel, blink, independent ocular motion, rubber wobble, looping overshoot, grotesque squash, lighting flicker, large perspective shift, or hard black outline.

### 4. Data Binding contract

Create View Model `PandlyFaceVM` with exactly:

- `lookX`: Number, -1..1, default 0
- `lookY`: Number, -1..1, default 0
- `pressX`: Number, -1..1, default 0
- `pressY`: Number, -1..1, default 0
- `pressAmount`: Number, 0..1, default 0
- `isTouching`: Boolean, default false
- `reactionIndex`: Number, 0..4, default 0
- `reduceMotion`: Boolean, default false
- `idleEnabled`: Boolean, default true

Create default State Machine `PandlyFaceSM` and control it through Data Binding. Do not define a separate legacy state-machine-input contract.

Behavior:

- while `isTouching` is true, smoothly follow `lookX/lookY` with whole-face parallax;
- localize deformation using `pressX/pressY`;
- map `pressAmount` to at most 8% local cheek/head compression and 12% nose compression;
- release or cancellation returns to neutral without snapping;
- `reactionIndex`: 0 neutral, 1 happy, 2 surprised, 3 cheek press, 4 nose press;
- happy uses mouth, cheeks, and ears only;
- surprised uses the alternate mouth and ears only;
- mouth variants are mutually exclusive;
- every animation and transition is interruptible.

Timing targets:

- visual pointer response: next rendered frame;
- target smoothing half-life: 55–85 ms;
- press-in: 80–100 ms;
- release: 180–240 ms, critically damped, no bounce;
- tap delight: 320–480 ms, interruptible;
- idle: restrained breathing/ear micro-motion only, with no blink and no ocular change.

Pointer down during release must immediately retake control. Pointer cancel, exit, app backgrounding, and disposal must converge safely to neutral.

### 5. Reduced motion and power

When `reduceMotion` is true:

- disable root rotation, parallax lag, squash, breathing, and idle ear motion;
- allow at most 2 px root translation or a static pressed-state change;
- preserve functional press feedback without flashing or pulsing;
- return to neutral within 120 ms.

When no pointer or transition is active, let the state machine settle instead of advancing continuously.

### 6. Pointer preview

Flutter is the production source of pointer coordinates. Optional editor listeners may be added only for preview:

- Pointer Down → `isTouching = true`
- Pointer Move → update normalized `lookX/lookY/pressX/pressY`
- Pointer Up / Exit → `isTouching = false`, `pressAmount = 0`

Editor listeners must not become a hidden Flutter dependency.

### 7. QA gate

Create an editor-only debug mode, disabled by default, for pointer target and deformation regions. It must not draw or imply ocular internals.

Before completion verify:

- exactly two blank ivory oval insets are visible;
- pupils, iris, catchlights, black eye marks, eyelids, eyelashes and eyebrows count equals zero in all states and blends;
- all nine reference targets are achievable without ocular changes;
- every edge/corner at `lookX/lookY = ±1`;
- rapid down/up/cancel and touch relocation while held;
- both anatomical sides;
- `reduceMotion`;
- no seams or chroma fringe at mobile display sizes;
- transparent background;
- master reference excluded;
- exact artboard, state-machine and View Model names;
- no unused authoring assets in runtime export.

Return a concise change summary, approximations, exported asset size, and any item requiring human visual approval. Do not claim production completion until the exported `.riv` passes all gates.

## END PROMPT


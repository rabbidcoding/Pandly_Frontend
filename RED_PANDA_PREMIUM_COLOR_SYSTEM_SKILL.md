---
name: red-panda-premium-color-system
title: "Red Panda Premium Color System"
version: "1.0.0"
status: "Production"
language: "es-419"
artifact_type: "AI coding-assistant skill"
scope: "Color only"
product_category:
  - "Social app"
  - "Roleplay app"
  - "Gen Z premium app"
design_direction:
  - "Apple-inspired restraint"
  - "Liquid Glass compatible"
  - "Red panda identity"
  - "Graphite-first dark interface"
owners:
  - "Product Design"
  - "Design Systems"
  - "Frontend Engineering"
  - "Brand"
---

# RED PANDA PREMIUM COLOR SYSTEM

## Skill de color para una app social y de roleplay premium Gen Z

> **Propósito:** proporcionar a una IA, asistente de código, diseñador o desarrollador un sistema de decisiones de color completo, consistente y verificable para una app social/roleplay inspirada en el panda rojo, construida sobre una base gris premium y una filosofía de diseño sobria, clara y deliberada.

---

# 0. Contrato de la skill

## 0.1 Objetivo

Esta skill gobierna exclusivamente el uso del color en el producto.

Debe utilizarse para:

- seleccionar colores de fondos;
- seleccionar colores de superficies;
- asignar colores a estados interactivos;
- definir jerarquía cromática;
- determinar contraste de texto e iconografía;
- decidir cuándo utilizar el acento del panda rojo;
- construir temas, tokens y variables de color;
- revisar consistencia visual;
- detectar combinaciones cromáticas incorrectas;
- mantener la identidad premium de la app;
- evitar una apariencia infantil, gamer genérica, excesivamente saturada o visualmente ruidosa;
- preservar legibilidad y accesibilidad;
- mantener compatibilidad visual con superficies translúcidas y Liquid Glass.

Esta skill **no define**:

- tipografía;
- tamaños;
- espaciado;
- layout;
- animaciones;
- bordes;
- radios;
- elevación;
- iconografía;
- ilustración;
- composición;
- componentes específicos;
- arquitectura de frontend.

Puede mencionar esos elementos únicamente cuando sea indispensable para explicar cómo debe aplicarse un color.

---

## 0.2 Resultado esperado

Al aplicar esta skill, toda pantalla debe sentirse:

- premium;
- sobria;
- contemporánea;
- reconocible;
- emocional sin ser estridente;
- juvenil sin ser infantil;
- tecnológica sin parecer una interfaz gamer genérica;
- social sin perder claridad;
- inmersiva para roleplay;
- compatible con una estética Liquid Glass;
- coherente tanto en estados tranquilos como en estados activos;
- claramente asociada al panda rojo mediante un acento cálido y controlado.

---

## 0.3 Filosofía central

La filosofía cromática se resume así:

> **El gris construye el producto. El rojo panda crea la emoción. Los neutros transmiten la información.**

La identidad no debe depender de cubrir toda la interfaz con rojo o naranja.  
La identidad debe surgir del contraste entre una base graphite contenida y pequeñas intervenciones cálidas, precisas y memorables.

La aplicación debe utilizar el color como una herramienta de jerarquía, no como decoración arbitraria.

---

# 1. Paleta oficial e inmutable

La siguiente paleta es el conjunto oficial de colores sólidos.

No se deben introducir nuevos colores de marca, fondos, texto o iconografía sin una revisión formal del sistema.

## 1.1 Base y fondos

| Rol | Nombre | Hex | Token recomendado |
|---|---|---:|---|
| Fondo principal | Graphite Mist | `#17191D` | `color.background.primary` |
| Fondo secundario | Soft Graphite | `#1E2127` | `color.background.secondary` |
| Superficie elevada | Slate Glass | `#252A32` | `color.surface.elevated` |
| Línea o divisor sutil | Mist Line | `#313743` | `color.border.subtle` |

## 1.2 Colores panda rojo

| Rol | Nombre | Hex | Token recomendado |
|---|---|---:|---|
| Acento principal | Red Panda Ember | `#E6533C` | `color.accent.primary` |
| Hover o activo | Ember Glow | `#FF6A4D` | `color.accent.active` |
| Acento profundo | Burnt Red | `#C63D2F` | `color.accent.deep` |
| Toque cálido secundario | Soft Fur Orange | `#F08A5B` | `color.accent.warm` |

## 1.3 Neutros premium

| Rol | Nombre | Hex | Token recomendado |
|---|---|---:|---|
| Texto principal | Snow White | `#F5F7FA` | `color.text.primary` |
| Texto secundario | Cool Silver | `#A9B0BC` | `color.text.secondary` |
| Texto terciario | Muted Gray | `#7D8592` | `color.text.tertiary` |
| Íconos suaves | Frost Gray | `#C8CED8` | `color.icon.neutral` |

---

# 2. Identidad cromática del producto

## 2.1 Concepto de marca

El sistema une tres ideas:

1. **Graphite premium**  
   Representa precisión, tecnología, profundidad y madurez.

2. **Calidez del panda rojo**  
   Representa expresión, curiosidad, comunidad, juego, afinidad y personalidad.

3. **Neutros fríos y limpios**  
   Representan legibilidad, confianza, orden y claridad operativa.

La tensión entre grises fríos y acentos cálidos es intencional.  
El gris evita que el producto se vuelva infantil.  
El rojo anaranjado evita que el producto se vuelva corporativo, distante o genérico.

---

## 2.2 Interpretación “Apple-inspired”

La referencia a Apple o Steve Jobs debe entenderse como una filosofía de reducción y disciplina, no como una copia visual.

La aplicación debe:

- mostrar menos color, pero con mayor intención;
- usar el acento para decisiones y momentos importantes;
- evitar gradientes multicolor sin función;
- evitar distribuir el rojo uniformemente;
- reservar el mayor contraste para la acción principal;
- dejar que el contenido social sea el elemento visual variable;
- mantener la interfaz base estable y reconocible;
- convertir la restricción cromática en identidad.

La regla esencial es:

> **El producto no debe intentar demostrar que tiene una paleta; debe hacer que la paleta parezca inevitable.**

---

# 3. Arquitectura cromática

## 3.1 Capas del sistema

El sistema está dividido en cuatro capas:

### Capa A — Entorno

Define el espacio visual general:

- Graphite Mist;
- Soft Graphite.

### Capa B — Superficie

Define contenedores y separación:

- Slate Glass;
- Mist Line.

### Capa C — Identidad

Define energía, marca e interacción:

- Red Panda Ember;
- Ember Glow;
- Burnt Red;
- Soft Fur Orange.

### Capa D — Información

Define lectura e iconografía:

- Snow White;
- Cool Silver;
- Muted Gray;
- Frost Gray.

Una IA no debe elegir un color por similitud estética.  
Debe elegir primero la capa correcta y después el token correspondiente.

---

## 3.2 Prioridad cromática

Orden de prioridad visual esperado:

1. Snow White en contenido crítico.
2. Ember Glow en interacción activa prioritaria.
3. Red Panda Ember en identidad o acción principal.
4. Frost Gray en iconografía funcional.
5. Cool Silver en información secundaria.
6. Soft Fur Orange en calidez editorial o social.
7. Muted Gray en información de baja prioridad.
8. Burnt Red en profundidad, énfasis oscuro o estado presionado.
9. Mist Line en estructura.
10. Slate Glass en superficie.
11. Soft Graphite en separación de planos.
12. Graphite Mist como campo base.

La prioridad no depende únicamente del brillo.  
Depende del rol semántico, el área ocupada y el contraste con el entorno.

---

# 4. Reglas de proporción

## 4.1 Distribución recomendada

En una pantalla promedio:

| Familia | Proporción visual orientativa |
|---|---:|
| Bases graphite | 70–82% |
| Superficies y separadores | 10–18% |
| Neutros informativos | 6–12% |
| Acentos panda rojo | 3–8% |

Estas cifras son orientativas, no una fórmula rígida.

El principio obligatorio es que los acentos cálidos nunca dominen permanentemente el campo visual.

---

## 4.2 Regla 80/15/5

Como configuración inicial:

- **80%** base graphite;
- **15%** neutros y superficies;
- **5%** acento panda rojo.

Esta distribución produce una apariencia premium y deja que el rojo mantenga su poder de señalización.

Una pantalla donde el acento supera aproximadamente una quinta parte del área visible debe revisarse, salvo que el contenido narrativo o una experiencia inmersiva requiera intencionalmente una escena cromática especial.

---

## 4.3 Densidad del acento

La IA debe estimar la densidad del acento según tres variables:

- cantidad de elementos coloreados;
- superficie total coloreada;
- simultaneidad de estados activos.

No es suficiente contar botones.

Ejemplo:

- un botón pequeño, tres badges y un indicador activo pueden ser correctos;
- un header completo, cinco botones y diez íconos en rojo pueden exceder la densidad aun cuando cada elemento sea pequeño.

---

# 5. Base y fondos

# 5.1 Graphite Mist — `#17191D`

## Rol

Es el fondo principal y el color estructural más importante de la aplicación.

## Carácter

- profundo;
- sobrio;
- ligeramente frío;
- tecnológico;
- neutral;
- menos agresivo que un negro absoluto;
- suficientemente oscuro para generar contraste;
- suficientemente matizado para conservar sensación material.

## Por qué funciona

Graphite Mist crea una base premium porque:

- reduce la fatiga producida por contrastes extremos;
- permite que Snow White se lea con gran claridad;
- amplifica el acento cálido del panda rojo;
- mantiene profundidad visual;
- funciona bien detrás de transparencias;
- evita una estética completamente negra y genérica;
- permite que imágenes, avatares y contenido social destaquen.

## Uso correcto

Debe utilizarse como:

- fondo raíz;
- fondo de navegación global;
- color detrás de superficies translúcidas;
- campo visual de pantallas principales;
- fondo de experiencias inmersivas oscuras;
- color de continuidad entre pantallas.

## Restricciones

No debe sustituirse con Soft Graphite en toda la app.  
Si todo es Soft Graphite, se pierde profundidad.  
Si todo es Graphite Mist sin superficies diferenciadas, se pierde jerarquía.

## Regla de producción

Toda pantalla debe tener un plano raíz explícito en Graphite Mist, salvo una excepción documentada.

---

# 5.2 Soft Graphite — `#1E2127`

## Rol

Es el fondo secundario y el primer nivel de diferenciación sobre Graphite Mist.

## Carácter

- más abierto;
- ligeramente más luminoso;
- discreto;
- funcional;
- estable;
- no protagonista.

## Por qué funciona

Soft Graphite separa regiones sin generar cortes fuertes.

Sirve para:

- organizar;
- crear profundidad;
- distinguir zonas persistentes;
- reducir dependencia de líneas;
- sostener contenido de alta densidad;
- dar respiración a paneles secundarios.

## Uso correcto

Puede utilizarse en:

- navegación secundaria;
- columnas laterales;
- zonas de conversación;
- bandejas;
- fondos de secciones;
- áreas inferiores o superiores;
- paneles persistentes;
- estados de reposo en controles amplios.

## Restricciones

No debe utilizarse como acento.  
No debe competir con Slate Glass.  
No debe colocarse como texto sobre Graphite Mist.

## Regla de producción

Soft Graphite representa una región, no una acción.

---

# 5.3 Slate Glass — `#252A32`

## Rol

Es la superficie elevada sólida del sistema.

## Carácter

- táctil;
- contenido;
- premium;
- ligeramente mineral;
- equilibrado entre calidez y frialdad;
- claramente diferenciado del fondo.

## Por qué funciona

Slate Glass proporciona un nivel de superficie suficientemente visible sin romper la atmósfera graphite.

Permite:

- separar tarjetas;
- expresar elevación;
- contener elementos interactivos;
- sostener controles;
- mantener cohesión con Liquid Glass;
- ofrecer una alternativa sólida cuando la transparencia no es adecuada.

## Uso correcto

Debe emplearse en:

- tarjetas sólidas;
- paneles elevados;
- menús;
- selectores;
- superficies flotantes;
- controles con necesidad de contraste estable;
- skeletons o placeholders;
- estados seleccionados neutros.

## Restricciones

No debe ocupar toda la pantalla.  
No debe reemplazar a Graphite Mist como fondo raíz.  
No debe utilizarse como color de texto.

## Regla de producción

Slate Glass debe indicar que algo está por encima del plano base, aunque no exista sombra.

---

# 5.4 Mist Line — `#313743`

## Rol

Es el color estructural de separación sutil.

## Carácter

- preciso;
- frío;
- discreto;
- no decorativo;
- ligeramente metálico.

## Por qué funciona

Mist Line ofrece separación suficiente entre superficies oscuras sin crear contornos duros.

## Uso correcto

Puede utilizarse en:

- divisores;
- contornos sutiles;
- separadores de listas;
- límites de campos;
- bordes en estado de reposo;
- delimitación de paneles;
- indicadores estructurales no activos.

## Restricciones

No debe ser texto normal.  
No debe ser un ícono funcional principal.  
No debe utilizarse como acento seleccionado.  
No debe multiplicarse en cada contenedor.

## Regla de producción

Si una superficie ya se distingue claramente por su color, no añadir Mist Line de forma automática.

---

# 6. Acentos del panda rojo

# 6.1 Red Panda Ember — `#E6533C`

## Rol

Es el acento principal de marca.

## Carácter

- cálido;
- expresivo;
- social;
- memorable;
- energético;
- premium cuando se usa con restricción;
- conectado al pelaje rojizo del panda rojo.

## Función emocional

Red Panda Ember representa:

- identidad;
- pertenencia;
- acción;
- afinidad;
- creación;
- presencia;
- expresión personal.

## Uso correcto

Debe reservarse para:

- acción primaria;
- identidad de marca;
- selección principal;
- indicadores sociales relevantes;
- énfasis puntual;
- elementos de avatar o marca;
- progreso con significado de producto;
- momentos de creación o publicación.

## Restricciones críticas

Red Panda Ember no debe:

- cubrir grandes áreas de forma rutinaria;
- utilizarse como texto pequeño sobre Slate Glass;
- utilizarse para cada ícono activo;
- aparecer simultáneamente en todos los elementos interactivos;
- representar error únicamente por ser rojo;
- convertirse en color genérico de notificación;
- usarse como fondo de texto blanco pequeño.

## Contraste

Red Panda Ember sobre Graphite Mist ofrece aproximadamente **4.75:1**.

Esto significa:

- puede utilizarse como texto de tamaño normal sobre Graphite Mist bajo el criterio AA;
- no mantiene ese nivel sobre Slate Glass;
- debe usarse con cautela en elementos finos;
- no debe colocarse como texto sobre Mist Line.

Snow White sobre Red Panda Ember ofrece aproximadamente **3.45:1**, insuficiente para texto pequeño normal.

### Regla obligatoria

Un botón sólido Red Panda Ember no debe utilizar Snow White para etiquetas pequeñas si la accesibilidad es un requisito estricto.

Opciones permitidas, utilizando únicamente esta paleta:

- usar Burnt Red como fondo con Snow White;
- usar Ember Glow como fondo con Graphite Mist;
- utilizar Red Panda Ember como borde, indicador o acento, no como fondo;
- aumentar tamaño y peso solo cuando el criterio de texto grande sea válido;
- validar el contraste real antes de producción.

---

# 6.2 Ember Glow — `#FF6A4D`

## Rol

Es el estado activo, iluminado y más energético del sistema.

## Carácter

- luminoso;
- inmediato;
- juvenil;
- táctil;
- optimista;
- expresivo.

## Función emocional

Ember Glow representa:

- activación;
- respuesta;
- cercanía;
- interacción;
- impulso;
- descubrimiento;
- recompensa visual.

## Uso correcto

Debe emplearse en:

- hover;
- foco cromático;
- estado activo;
- indicador en vivo;
- interacción presionada luminosa;
- feedback breve;
- elementos de alta atención;
- microacentos de descubrimiento.

## Restricciones

No debe convertirse en el acento de reposo de toda la app.  
Su potencia depende de aparecer después de un estado más calmado.

## Contraste

Ember Glow sobre Graphite Mist ofrece aproximadamente **6.22:1**.

Graphite Mist sobre Ember Glow ofrece el mismo contraste y es la combinación preferida para contenido pequeño dentro de una superficie sólida Ember Glow.

### Regla obligatoria

En un control sólido Ember Glow:

- preferir texto o iconografía Graphite Mist;
- evitar Snow White como primera opción;
- reservar el color sólido para una acción altamente prioritaria.

---

# 6.3 Burnt Red — `#C63D2F`

## Rol

Es el acento profundo del sistema.

## Carácter

- maduro;
- denso;
- estable;
- cálido;
- menos llamativo;
- más editorial.

## Función emocional

Burnt Red representa:

- profundidad;
- compromiso;
- estado presionado;
- énfasis serio;
- continuidad;
- intensidad controlada.

## Uso correcto

Puede utilizarse en:

- fondo de acciones cuando se necesita texto Snow White accesible;
- estado presionado;
- variación profunda del acento;
- contornos de alta densidad;
- marcadores intensos;
- zonas de identidad con menor luminosidad;
- énfasis premium.

## Contraste

Snow White sobre Burnt Red ofrece aproximadamente **4.76:1**.

Esta es la combinación sólida más segura de la paleta para:

- botón primario con texto claro;
- etiqueta compacta;
- control de acción;
- badge importante.

Burnt Red sobre Graphite Mist ofrece aproximadamente **3.44:1**, por lo que no debe utilizarse como texto pequeño o línea funcional crítica sobre el fondo principal.

### Regla obligatoria

Burnt Red funciona mejor como **superficie de acento**, no como texto oscuro sobre fondos graphite.

---

# 6.4 Soft Fur Orange — `#F08A5B`

## Rol

Es el acento cálido secundario.

## Carácter

- amigable;
- orgánico;
- narrativo;
- acogedor;
- menos urgente que Ember Glow;
- asociado a la textura y calidez del panda rojo.

## Función emocional

Soft Fur Orange representa:

- creatividad;
- roleplay;
- contenido narrativo;
- comunidad;
- calidez;
- descubrimiento social;
- rasgos de personalidad.

## Uso correcto

Debe utilizarse en:

- detalles narrativos;
- categorías de roleplay;
- highlights editoriales;
- etiquetas cálidas;
- marcadores de comunidad;
- estados de afinidad;
- elementos relacionados con creatividad;
- información destacada que no sea la acción primaria.

## Restricciones

No debe competir simultáneamente con Red Panda Ember en el mismo nivel jerárquico.

## Contraste

Soft Fur Orange sobre Graphite Mist ofrece aproximadamente **7.12:1**.

Puede utilizarse como texto o iconografía funcional sobre los fondos oscuros principales.

### Regla obligatoria

Usar Soft Fur Orange cuando el mensaje sea **cálido o narrativo**.  
Usar Red Panda Ember cuando el mensaje sea **identidad o acción**.

---

# 7. Neutros premium

# 7.1 Snow White — `#F5F7FA`

## Rol

Es el color de máxima legibilidad y máxima prioridad informativa.

## Carácter

- limpio;
- nítido;
- ligeramente frío;
- premium;
- menos duro que un blanco absoluto.

## Uso correcto

Debe utilizarse en:

- títulos;
- contenido principal;
- valores importantes;
- etiquetas de máxima prioridad;
- iconografía crítica;
- texto sobre Burnt Red;
- información que no puede perderse.

## Restricciones

No usar Snow White en todo el texto.  
La ausencia de jerarquía produce ruido incluso cuando el contraste es excelente.

## Contraste

Sobre Graphite Mist ofrece aproximadamente **16.40:1**.  
Sobre Soft Graphite ofrece aproximadamente **15.03:1**.  
Sobre Slate Glass ofrece aproximadamente **13.44:1**.

### Regla obligatoria

Snow White debe indicar prioridad, no simplemente legibilidad.

---

# 7.2 Cool Silver — `#A9B0BC`

## Rol

Es el color secundario de lectura.

## Carácter

- equilibrado;
- frío;
- claro;
- sofisticado;
- menos dominante.

## Uso correcto

Debe emplearse en:

- subtítulos;
- descripciones;
- metadatos relevantes;
- etiquetas secundarias;
- contenido de apoyo;
- estados informativos;
- texto complementario.

## Contraste

Sobre Graphite Mist ofrece aproximadamente **8.06:1**.  
Sobre Soft Graphite ofrece aproximadamente **7.39:1**.  
Sobre Slate Glass ofrece aproximadamente **6.61:1**.

Cool Silver es una opción segura para texto normal sobre las superficies principales.

### Regla obligatoria

Cuando Snow White sea demasiado dominante, usar Cool Silver antes de reducir opacidad arbitrariamente.

---

# 7.3 Muted Gray — `#7D8592`

## Rol

Es el color terciario y de baja prioridad.

## Carácter

- discreto;
- silencioso;
- funcional;
- reservado.

## Uso correcto

Puede utilizarse en:

- timestamps;
- metadatos no críticos;
- placeholders;
- estados inactivos;
- etiquetas auxiliares;
- información de menor prioridad;
- elementos deshabilitados cuando continúen siendo legibles.

## Contraste

Sobre Graphite Mist ofrece aproximadamente **4.73:1**.  
Sobre Soft Graphite ofrece aproximadamente **4.33:1**.  
Sobre Slate Glass ofrece aproximadamente **3.88:1**.

### Consecuencia

Muted Gray es válido para texto normal sobre Graphite Mist, pero no debe asumirse automáticamente seguro sobre superficies más claras.

### Regla obligatoria

- En Graphite Mist: permitido para texto terciario.
- En Soft Graphite: usar con cautela y validar tamaño.
- En Slate Glass: no usar para texto pequeño crítico.
- En Mist Line: evitar como texto.

---

# 7.4 Frost Gray — `#C8CED8`

## Rol

Es el neutral preferido para iconografía suave y controles.

## Carácter

- limpio;
- frío;
- técnico;
- preciso;
- visible sin competir con Snow White.

## Uso correcto

Debe emplearse en:

- iconografía funcional;
- controles de navegación;
- símbolos;
- botones secundarios;
- estados neutros;
- indicadores de acción no primaria;
- elementos visuales que necesitan claridad sin máxima prioridad.

## Contraste

Sobre Graphite Mist ofrece aproximadamente **11.13:1**.  
Sobre Soft Graphite ofrece aproximadamente **10.20:1**.  
Sobre Slate Glass ofrece aproximadamente **9.12:1**.

### Regla obligatoria

Frost Gray es el color predeterminado de iconografía activa neutral.  
Snow White se reserva para iconografía crítica o seleccionada de máxima prioridad.

---

# 8. Jerarquía semántica

## 8.1 Fondos

| Nivel | Token | Función |
|---|---|---|
| 0 | Graphite Mist | Plano raíz |
| 1 | Soft Graphite | Región secundaria |
| 2 | Slate Glass | Superficie elevada |
| 3 | Mist Line | Separación y contorno |

La IA debe respetar este orden.

No debe colocar Graphite Mist como superficie elevada sobre Slate Glass para simular elevación inversa sin una razón documentada.

---

## 8.2 Texto

| Nivel | Token | Función |
|---|---|---|
| Primario | Snow White | Información esencial |
| Secundario | Cool Silver | Información de apoyo |
| Terciario | Muted Gray | Información de baja prioridad |
| Acentuado | Ember Glow o Soft Fur Orange | Información cálida o activa validada |
| Profundo | Snow White sobre Burnt Red | Acción sólida accesible |

No utilizar Red Panda Ember como color de texto general sobre todas las superficies.

---

## 8.3 Iconografía

| Estado | Color |
|---|---|
| Neutral activo | Frost Gray |
| Neutral secundario | Cool Silver |
| Inactivo | Muted Gray |
| Seleccionado principal | Red Panda Ember |
| Interacción activa | Ember Glow |
| Narrativo o creativo | Soft Fur Orange |
| Acción sólida profunda | Snow White sobre Burnt Red |

---

# 9. Estados interactivos

## 9.1 Estado de reposo

El estado de reposo debe sentirse calmado.

Combinaciones recomendadas:

- fondo Graphite Mist;
- superficie Soft Graphite o Slate Glass;
- contenido Snow White o Cool Silver;
- iconografía Frost Gray;
- borde Mist Line;
- acento Red Panda Ember únicamente cuando exista prioridad.

---

## 9.2 Hover

El hover debe elevar la energía sin cambiar la identidad del control.

Reglas:

- Red Panda Ember puede evolucionar a Ember Glow;
- Frost Gray puede evolucionar a Snow White;
- Mist Line puede evolucionar a Frost Gray con opacidad controlada;
- Slate Glass puede mantenerse y recibir una señal Ember Glow;
- no introducir un color nuevo;
- no cambiar múltiples elementos a Ember Glow simultáneamente.

---

## 9.3 Presionado

El estado presionado debe sentirse más profundo, no simplemente más brillante.

Reglas:

- Red Panda Ember puede evolucionar a Burnt Red;
- Ember Glow puede regresar a Red Panda Ember;
- una superficie neutra puede pasar de Slate Glass a Soft Graphite;
- el contenido debe mantener contraste;
- no utilizar Burnt Red como texto sobre Graphite Mist.

---

## 9.4 Seleccionado

Un estado seleccionado persistente debe ser menos brillante que un hover transitorio.

Preferencias:

1. Red Panda Ember como indicador pequeño;
2. Red Panda Ember como borde o subrayado;
3. Soft Fur Orange para selección narrativa;
4. Slate Glass como superficie seleccionada neutral;
5. Ember Glow únicamente para selección activa de alta intensidad.

---

## 9.5 Deshabilitado

El estado deshabilitado debe permanecer comprensible.

Usar:

- Muted Gray para contenido;
- Mist Line para estructura;
- Soft Graphite para superficie;
- Graphite Mist para fondo.

No usar Red Panda Ember con opacidad mínima para indicar deshabilitado.  
Eso conserva una falsa sensación de acción.

---

## 9.6 Foco

El foco debe distinguirse del hover.

Usar:

- Ember Glow para foco de alta prioridad;
- Frost Gray para foco neutral;
- Red Panda Ember para controles de identidad;
- Mist Line no es suficiente como único indicador de foco cuando la interacción requiere accesibilidad clara.

---

# 10. Transparencias permitidas

No se deben crear nuevos colores de marca.  
Las transparencias deben derivarse únicamente de los doce colores oficiales.

## 10.1 Escala de opacidad recomendada

| Nivel | Opacidad | Uso cromático |
|---|---:|---|
| Ghost | 6% | presencia mínima |
| Subtle | 10% | superficie muy ligera |
| Soft | 14% | superficie secundaria |
| Medium | 20% | borde o estado visible |
| Strong | 28% | interacción clara |
| Emphasis | 40% | señal cromática intensa |
| Solid | 100% | color oficial sólido |

La escala debe implementarse como tokens.

---

## 10.2 Neutros translúcidos

### Snow White translúcido

Permitido para:

- reflejo;
- brillo;
- superficie glass;
- contorno claro;
- feedback neutro;
- overlay informativo.

No debe utilizarse para crear múltiples blancos arbitrarios.

### Graphite Mist translúcido

Permitido para:

- oscurecimiento contextual;
- profundidad;
- separación sobre imágenes;
- estabilización del contraste.

### Frost Gray translúcido

Permitido para:

- iconografía atenuada;
- bordes técnicos;
- indicadores secundarios.

---

## 10.3 Acentos translúcidos

### Red Panda Ember translúcido

Permitido para:

- fondo de selección;
- halo de identidad;
- estado social;
- superficie de énfasis ligero.

### Ember Glow translúcido

Permitido para:

- hover;
- foco;
- respuesta;
- indicación activa temporal.

### Soft Fur Orange translúcido

Permitido para:

- roleplay;
- contenido narrativo;
- etiquetas cálidas;
- afinidad.

### Burnt Red translúcido

Permitido para:

- profundidad;
- estado presionado;
- énfasis oscuro;
- control de intensidad.

---

# 11. Compatibilidad con Liquid Glass

## 11.1 Principio

El Liquid Glass no debe introducir una paleta paralela.

Debe utilizar:

- Graphite Mist como entorno;
- Soft Graphite o Slate Glass como base de superficie;
- Snow White en opacidades controladas para refracción visual;
- Mist Line para contorno sutil;
- Red Panda Ember o Ember Glow como señal interna;
- Frost Gray para iconografía;
- Cool Silver para contenido secundario.

---

## 11.2 Glass neutro

Composición conceptual:

- entorno: Graphite Mist;
- superficie: Snow White con opacidad baja;
- contorno: Snow White o Mist Line;
- contenido: Snow White, Cool Silver o Frost Gray;
- acento: Red Panda Ember.

La transparencia no sustituye al contraste.  
Toda superficie glass debe validarse sobre el contenido real situado detrás.

---

## 11.3 Glass de identidad

Una superficie glass de identidad puede utilizar Red Panda Ember o Soft Fur Orange a baja opacidad, pero:

- no debe colorear toda la pantalla;
- debe mantener lectura;
- debe expresar pertenencia, creación o actividad;
- debe evitar convertirse en una mancha saturada;
- debe regresar a una base neutral al terminar la interacción.

---

## 11.4 Regla de estabilización

Cuando el fondo detrás del glass sea variable:

- usar Graphite Mist translúcido para estabilizar;
- elevar texto a Snow White;
- elevar iconografía a Frost Gray;
- evitar Muted Gray;
- no depender únicamente de Mist Line.

---

# 12. Matriz de contraste

Los siguientes valores son aproximados y se basan en los colores sólidos oficiales.

## 12.1 Neutros sobre fondos

| Primer plano | Graphite Mist | Soft Graphite | Slate Glass | Mist Line |
|---|---:|---:|---:|---:|
| Snow White | 16.40:1 | 15.03:1 | 13.44:1 | 11.13:1 |
| Cool Silver | 8.06:1 | 7.39:1 | 6.61:1 | 5.47:1 |
| Muted Gray | 4.73:1 | 4.33:1 | 3.88:1 | 3.21:1 |
| Frost Gray | 11.13:1 | 10.20:1 | 9.12:1 | 7.55:1 |

## 12.2 Acentos sobre fondos

| Primer plano | Graphite Mist | Soft Graphite | Slate Glass | Mist Line |
|---|---:|---:|---:|---:|
| Red Panda Ember | 4.75:1 | 4.35:1 | 3.89:1 | 3.22:1 |
| Ember Glow | 6.22:1 | 5.70:1 | 5.10:1 | 4.22:1 |
| Burnt Red | 3.44:1 | 3.16:1 | 2.82:1 | 2.34:1 |
| Soft Fur Orange | 7.12:1 | 6.52:1 | 5.83:1 | 4.83:1 |

---

## 12.3 Interpretación operativa

### Seguro para texto normal

- Snow White sobre todos los fondos base;
- Cool Silver sobre todos los fondos base;
- Frost Gray sobre todos los fondos base;
- Ember Glow sobre Graphite Mist, Soft Graphite y Slate Glass;
- Soft Fur Orange sobre todos los fondos base;
- Red Panda Ember sobre Graphite Mist.

### Condicional

- Muted Gray sobre Graphite Mist;
- Muted Gray sobre Soft Graphite;
- Red Panda Ember sobre Soft Graphite;
- Ember Glow sobre Mist Line;
- Soft Fur Orange sobre Mist Line.

### Evitar para texto normal

- Muted Gray sobre Slate Glass;
- Muted Gray sobre Mist Line;
- Red Panda Ember sobre Slate Glass;
- Red Panda Ember sobre Mist Line;
- Burnt Red sobre cualquiera de los fondos graphite;
- Snow White sobre Red Panda Ember para texto pequeño.

---

# 13. Combinaciones preferidas

## 13.1 Lectura principal

- Snow White sobre Graphite Mist.
- Snow White sobre Soft Graphite.
- Snow White sobre Slate Glass.

## 13.2 Lectura secundaria

- Cool Silver sobre Graphite Mist.
- Cool Silver sobre Soft Graphite.
- Cool Silver sobre Slate Glass.

## 13.3 Iconografía

- Frost Gray sobre Graphite Mist.
- Frost Gray sobre Soft Graphite.
- Frost Gray sobre Slate Glass.

## 13.4 Acción primaria sólida

- Graphite Mist sobre Ember Glow.
- Snow White sobre Burnt Red.

## 13.5 Acción primaria no sólida

- Red Panda Ember sobre Graphite Mist.
- Ember Glow sobre Soft Graphite.
- Red Panda Ember como borde o indicador.

## 13.6 Expresión narrativa

- Soft Fur Orange sobre Graphite Mist.
- Soft Fur Orange sobre Soft Graphite.
- Snow White acompañado por Soft Fur Orange.

---

# 14. Combinaciones prohibidas o desaconsejadas

## 14.1 Prohibidas en producción sin excepción documentada

- Burnt Red como texto pequeño sobre Graphite Mist.
- Burnt Red como texto pequeño sobre Soft Graphite.
- Burnt Red como texto pequeño sobre Slate Glass.
- Snow White como texto pequeño sobre Red Panda Ember.
- Muted Gray como texto crítico sobre Slate Glass.
- Muted Gray como texto crítico sobre Mist Line.
- Mist Line como texto de contenido.
- Slate Glass como texto.
- Graphite Mist como texto sobre Soft Graphite.
- varios acentos cálidos compitiendo como acciones primarias.

## 14.2 Desaconsejadas

- Snow White en todos los niveles de texto;
- Ember Glow como color permanente de navegación completa;
- Soft Fur Orange para error;
- Red Panda Ember en cada ícono seleccionado;
- Burnt Red como sustituto de negro;
- Mist Line como relleno principal;
- Slate Glass como fondo raíz;
- Red Panda Ember y Soft Fur Orange con la misma jerarquía en un mismo grupo.

---

# 15. Semántica del acento

## 15.1 Acción

Usar Red Panda Ember o Ember Glow.

## 15.2 Actividad

Usar Ember Glow.

## 15.3 Profundidad o presión

Usar Burnt Red.

## 15.4 Narrativa y roleplay

Usar Soft Fur Orange.

## 15.5 Marca

Usar Red Panda Ember.

## 15.6 Información

Usar Snow White, Cool Silver o Muted Gray.

## 15.7 Iconografía neutral

Usar Frost Gray.

## 15.8 Estructura

Usar Graphite Mist, Soft Graphite, Slate Glass o Mist Line.

La IA nunca debe asignar un color únicamente porque “se ve bonito”.  
Debe justificarlo mediante una de estas funciones.

---

# 16. Reglas para una app social

## 16.1 Identidad de usuario

El acento de marca puede acompañar:

- avatar seleccionado;
- identidad propia;
- creación;
- perfil activo;
- presencia editorial.

No debe colorear todos los perfiles con Red Panda Ember.

---

## 16.2 Conversación

En mensajería:

- Graphite Mist sostiene el espacio;
- Soft Graphite separa áreas;
- Slate Glass contiene mensajes o acciones;
- Snow White expresa contenido principal;
- Cool Silver expresa contexto;
- Muted Gray expresa tiempo;
- Red Panda Ember identifica acciones importantes;
- Soft Fur Orange identifica momentos narrativos o roleplay.

---

## 16.3 Comunidades

Las comunidades pueden utilizar variaciones de intensidad y opacidad de los acentos oficiales, pero no nuevos colores.

La variedad debe lograrse mediante:

- Red Panda Ember;
- Ember Glow;
- Burnt Red;
- Soft Fur Orange;
- opacidad;
- densidad;
- combinación con los fondos graphite.

---

## 16.4 Estados en línea

No crear un color adicional.

Opciones permitidas:

- Ember Glow para presencia activa;
- Soft Fur Orange para presencia social cálida;
- Red Panda Ember para estado propio o de alta prioridad;
- Muted Gray para inactivo.

La semántica elegida debe ser consistente en toda la aplicación.

---

# 17. Reglas para una app de roleplay

## 17.1 Inmersión

El sistema graphite debe permanecer como marco estable.  
El roleplay puede intensificar los acentos, pero no debe destruir la identidad base.

## 17.2 Narrativa

Soft Fur Orange es el acento narrativo preferido.

Debe utilizarse en:

- etiquetas de escena;
- contexto narrativo;
- elementos creativos;
- creación de personaje;
- ambientación social;
- marcadores de rol.

## 17.3 Acción dramática

Red Panda Ember puede utilizarse para:

- decisión importante;
- intervención;
- respuesta;
- creación;
- transición narrativa.

## 17.4 Clímax visual

Ember Glow puede aparecer de forma breve para:

- confirmación;
- activación;
- descubrimiento;
- transición;
- feedback.

No debe permanecer activo durante toda una sesión.

---

# 18. Algoritmo de decisión para una IA

Cuando una IA de diseño o código necesite elegir un color, debe seguir este proceso.

## Paso 1 — Identificar el rol

Clasificar el elemento como:

- fondo;
- región;
- superficie;
- separador;
- texto;
- ícono;
- acción;
- estado;
- marca;
- narrativa.

## Paso 2 — Identificar la prioridad

Clasificarlo como:

- crítica;
- primaria;
- secundaria;
- terciaria;
- decorativa.

## Paso 3 — Identificar la duración

Clasificarlo como:

- permanente;
- persistente;
- temporal;
- transitorio.

## Paso 4 — Elegir familia

- estructura → graphite;
- información → neutros;
- identidad → Red Panda Ember;
- actividad → Ember Glow;
- profundidad → Burnt Red;
- narrativa → Soft Fur Orange.

## Paso 5 — Validar contraste

Comprobar:

- color de primer plano;
- color de fondo;
- tamaño y peso del contenido;
- transparencia;
- imagen o contenido detrás;
- estado activo;
- modo de visualización.

## Paso 6 — Validar densidad

Comprobar:

- cuántos acentos ya existen;
- cuánto espacio ocupan;
- si compiten entre sí;
- si el acento conserva rareza.

## Paso 7 — Validar coherencia

Comprobar:

- que el mismo estado use el mismo color;
- que no se haya introducido otro hex;
- que no exista una variante arbitraria;
- que la decisión tenga una justificación semántica.

## Paso 8 — Emitir decisión

La IA debe devolver:

1. token elegido;
2. valor hexadecimal;
3. función semántica;
4. fondo esperado;
5. contraste aproximado cuando corresponda;
6. estado;
7. riesgo de accesibilidad;
8. alternativa permitida.

---

# 19. Reglas de razonamiento para asistentes de código

## 19.1 Nunca inferir colores nuevos

Si el usuario pide “un rojo un poco más brillante”, usar Ember Glow.  
Si pide “un rojo más profundo”, usar Burnt Red.  
Si pide “un naranja suave”, usar Soft Fur Orange.

No generar otro hexadecimal.

---

## 19.2 Nunca usar nombres de framework como semántica

Incorrecto:

- `red500`;
- `gray900`;
- `orange300`.

Correcto:

- `redPandaEmber`;
- `graphiteMist`;
- `softFurOrange`.

Los nombres deben expresar intención de producto.

---

## 19.3 No codificar colores directamente en componentes

La IA debe utilizar tokens.

Incorrecto:

```dart
color: const Color(0xFFE6533C)
```

Correcto:

```dart
color: AppColors.redPandaEmber
```

---

## 19.4 No bajar opacidad para resolver toda jerarquía

La jerarquía principal debe usar:

- Snow White;
- Cool Silver;
- Muted Gray.

La opacidad debe ser una herramienta secundaria, no un sustituto de tokens.

---

## 19.5 No asumir que rojo significa error

Red Panda Ember es color de marca y acción.

Un error no debe asignarse automáticamente a Red Panda Ember sin analizar el riesgo de confundir marca con fallo.

Esta skill no incorpora un color exclusivo de error.  
Cuando el producto necesite una semántica de error independiente, deberá aprobar una extensión formal de la paleta.

---

# 20. Tokens oficiales

## 20.1 Tokens base

```yaml
color:
  background:
    primary: "#17191D"
    secondary: "#1E2127"

  surface:
    elevated: "#252A32"

  border:
    subtle: "#313743"

  accent:
    primary: "#E6533C"
    active: "#FF6A4D"
    deep: "#C63D2F"
    warm: "#F08A5B"

  text:
    primary: "#F5F7FA"
    secondary: "#A9B0BC"
    tertiary: "#7D8592"

  icon:
    neutral: "#C8CED8"
```

---

## 20.2 Tokens de interacción

```yaml
interaction:
  primary:
    rest:
      foreground: "#E6533C"
      background: "#17191D"
    hover:
      foreground: "#FF6A4D"
      background: "#17191D"
    pressed:
      foreground: "#F5F7FA"
      background: "#C63D2F"

  neutral:
    rest:
      foreground: "#C8CED8"
      background: "#1E2127"
    hover:
      foreground: "#F5F7FA"
      background: "#252A32"
    disabled:
      foreground: "#7D8592"
      background: "#1E2127"

  narrative:
    rest:
      foreground: "#F08A5B"
      background: "#17191D"
    active:
      foreground: "#FF6A4D"
      background: "#17191D"
```

---

## 20.3 Tokens de contenido

```yaml
content:
  high_emphasis: "#F5F7FA"
  medium_emphasis: "#A9B0BC"
  low_emphasis: "#7D8592"
  icon_default: "#C8CED8"
  identity: "#E6533C"
  active: "#FF6A4D"
  narrative: "#F08A5B"
```

---

# 21. Implementación Flutter

## 21.1 Clase de colores

```dart
import 'package:flutter/material.dart';

abstract final class AppColors {
  AppColors._();

  // Base and backgrounds
  static const Color graphiteMist = Color(0xFF17191D);
  static const Color softGraphite = Color(0xFF1E2127);
  static const Color slateGlass = Color(0xFF252A32);
  static const Color mistLine = Color(0xFF313743);

  // Red panda accents
  static const Color redPandaEmber = Color(0xFFE6533C);
  static const Color emberGlow = Color(0xFFFF6A4D);
  static const Color burntRed = Color(0xFFC63D2F);
  static const Color softFurOrange = Color(0xFFF08A5B);

  // Premium neutrals
  static const Color snowWhite = Color(0xFFF5F7FA);
  static const Color coolSilver = Color(0xFFA9B0BC);
  static const Color mutedGray = Color(0xFF7D8592);
  static const Color frostGray = Color(0xFFC8CED8);
}
```

---

## 21.2 Tokens semánticos Flutter

```dart
abstract final class SemanticColors {
  SemanticColors._();

  static const Color backgroundPrimary = AppColors.graphiteMist;
  static const Color backgroundSecondary = AppColors.softGraphite;
  static const Color surfaceElevated = AppColors.slateGlass;
  static const Color borderSubtle = AppColors.mistLine;

  static const Color textPrimary = AppColors.snowWhite;
  static const Color textSecondary = AppColors.coolSilver;
  static const Color textTertiary = AppColors.mutedGray;
  static const Color iconNeutral = AppColors.frostGray;

  static const Color accentPrimary = AppColors.redPandaEmber;
  static const Color accentActive = AppColors.emberGlow;
  static const Color accentPressed = AppColors.burntRed;
  static const Color accentNarrative = AppColors.softFurOrange;
}
```

---

## 21.3 Variantes de opacidad

```dart
abstract final class ColorOpacity {
  ColorOpacity._();

  static const double ghost = 0.06;
  static const double subtle = 0.10;
  static const double soft = 0.14;
  static const double medium = 0.20;
  static const double strong = 0.28;
  static const double emphasis = 0.40;
  static const double solid = 1.00;
}
```

---

## 21.4 Regla de implementación

Las opacidades deben aplicarse a colores oficiales:

```dart
final glassFill =
    AppColors.snowWhite.withValues(alpha: ColorOpacity.subtle);

final selectedFill =
    AppColors.redPandaEmber.withValues(alpha: ColorOpacity.soft);

final activeGlow =
    AppColors.emberGlow.withValues(alpha: ColorOpacity.medium);
```

No crear constantes con colores resultantes manualmente.

---

# 22. Implementación CSS

```css
:root {
  --color-graphite-mist: #17191d;
  --color-soft-graphite: #1e2127;
  --color-slate-glass: #252a32;
  --color-mist-line: #313743;

  --color-red-panda-ember: #e6533c;
  --color-ember-glow: #ff6a4d;
  --color-burnt-red: #c63d2f;
  --color-soft-fur-orange: #f08a5b;

  --color-snow-white: #f5f7fa;
  --color-cool-silver: #a9b0bc;
  --color-muted-gray: #7d8592;
  --color-frost-gray: #c8ced8;

  --color-background-primary: var(--color-graphite-mist);
  --color-background-secondary: var(--color-soft-graphite);
  --color-surface-elevated: var(--color-slate-glass);
  --color-border-subtle: var(--color-mist-line);

  --color-text-primary: var(--color-snow-white);
  --color-text-secondary: var(--color-cool-silver);
  --color-text-tertiary: var(--color-muted-gray);
  --color-icon-neutral: var(--color-frost-gray);

  --color-accent-primary: var(--color-red-panda-ember);
  --color-accent-active: var(--color-ember-glow);
  --color-accent-deep: var(--color-burnt-red);
  --color-accent-warm: var(--color-soft-fur-orange);
}
```

---

# 23. Implementación JSON

```json
{
  "color": {
    "background": {
      "primary": {
        "name": "Graphite Mist",
        "value": "#17191D"
      },
      "secondary": {
        "name": "Soft Graphite",
        "value": "#1E2127"
      }
    },
    "surface": {
      "elevated": {
        "name": "Slate Glass",
        "value": "#252A32"
      }
    },
    "border": {
      "subtle": {
        "name": "Mist Line",
        "value": "#313743"
      }
    },
    "accent": {
      "primary": {
        "name": "Red Panda Ember",
        "value": "#E6533C"
      },
      "active": {
        "name": "Ember Glow",
        "value": "#FF6A4D"
      },
      "deep": {
        "name": "Burnt Red",
        "value": "#C63D2F"
      },
      "warm": {
        "name": "Soft Fur Orange",
        "value": "#F08A5B"
      }
    },
    "text": {
      "primary": {
        "name": "Snow White",
        "value": "#F5F7FA"
      },
      "secondary": {
        "name": "Cool Silver",
        "value": "#A9B0BC"
      },
      "tertiary": {
        "name": "Muted Gray",
        "value": "#7D8592"
      }
    },
    "icon": {
      "neutral": {
        "name": "Frost Gray",
        "value": "#C8CED8"
      }
    }
  }
}
```

---

# 24. Política de consistencia

## 24.1 Fuente única

Debe existir una sola fuente de verdad para los colores.

No duplicar:

- hexadecimales;
- nombres;
- tokens;
- variantes;
- opacidades.

---

## 24.2 Prohibición de literales

Todo literal de color fuera del archivo oficial debe generar:

- advertencia en desarrollo;
- error de lint cuando sea posible;
- rechazo de revisión cuando afecte producción.

---

## 24.3 Revisión automática

Una IA de code review debe detectar:

- hex no autorizado;
- RGB no autorizado;
- HSL no autorizado;
- uso incorrecto de tokens;
- acento excesivo;
- contraste insuficiente;
- uso de color de marca como error;
- uso de Muted Gray sobre superficies no seguras;
- uso de Snow White sobre Red Panda Ember en texto pequeño;
- proliferación de opacidades no incluidas en la escala.

---

# 25. Invariantes de producción

Las siguientes reglas son obligatorias:

1. Graphite Mist es el fondo raíz predeterminado.
2. Soft Graphite representa regiones secundarias.
3. Slate Glass representa superficies elevadas.
4. Mist Line representa separación sutil.
5. Red Panda Ember representa identidad o acción primaria.
6. Ember Glow representa actividad o respuesta.
7. Burnt Red representa profundidad o estado presionado.
8. Soft Fur Orange representa calidez narrativa.
9. Snow White representa máxima prioridad.
10. Cool Silver representa información secundaria.
11. Muted Gray representa información terciaria.
12. Frost Gray representa iconografía neutral.
13. No se introducen hexadecimales nuevos.
14. No se usa acento cálido sin función semántica.
15. No se usa Snow White en todos los niveles de texto.
16. No se usa Burnt Red como texto sobre fondos graphite.
17. No se usa Red Panda Ember como fondo rutinario de texto pequeño blanco.
18. No se confunde marca con error.
19. Toda transparencia deriva de un color oficial.
20. Toda decisión de color debe poder explicarse con un token y un rol.

---

# 26. Checklist para la IA

Antes de producir código o diseño, responder internamente:

- ¿Cuál es el rol del elemento?
- ¿Es estructura, información, identidad o narrativa?
- ¿Cuál es su prioridad?
- ¿Debe llamar la atención de forma permanente o temporal?
- ¿Qué color ya domina la pantalla?
- ¿El acento conserva rareza?
- ¿Existe suficiente contraste?
- ¿La superficie detrás es estable?
- ¿El color mantiene su significado en todos los estados?
- ¿Se utilizó un token oficial?
- ¿Se evitó un color literal?
- ¿Se evitó introducir un nuevo tono?
- ¿La combinación es accesible?
- ¿La pantalla continúa sintiéndose graphite-first?
- ¿La presencia del panda rojo se siente intencional?
- ¿La app se ve premium y no infantil?
- ¿El color ayuda a comprender una decisión?
- ¿El mismo resultado podría lograrse con un neutral?
- ¿El acento es realmente necesario?
- ¿El resultado final conserva calma visual?

---

# 27. Criterios de aceptación

Una implementación se considera conforme cuando:

- utiliza únicamente los doce colores oficiales;
- las variantes transparentes derivan de esos colores;
- Graphite Mist es la base dominante;
- Red Panda Ember no está sobrerrepresentado;
- Ember Glow se reserva para estados activos;
- Burnt Red se utiliza con contraste correcto;
- Soft Fur Orange conserva función narrativa;
- Snow White, Cool Silver y Muted Gray expresan jerarquía clara;
- Frost Gray es la base de iconografía neutral;
- el contraste de texto ha sido validado;
- no existen colores hardcoded fuera de tokens;
- los estados interactivos mantienen semántica;
- la apariencia general es premium;
- la identidad de panda rojo es reconocible sin saturación;
- la aplicación mantiene consistencia entre social y roleplay;
- Liquid Glass no introduce colores externos;
- el sistema puede ser explicado y auditado.

---

# 28. Criterios de rechazo

Una implementación debe rechazarse cuando:

- introduce un nuevo rojo, naranja, gris o blanco;
- usa un color por preferencia estética sin función;
- convierte Ember Glow en color base;
- utiliza Red Panda Ember en grandes áreas sin justificación;
- utiliza Snow White sobre Red Panda Ember para texto pequeño;
- utiliza Muted Gray sobre Slate Glass para contenido crítico;
- utiliza Burnt Red como texto sobre Graphite Mist;
- colorea todos los íconos activos con el mismo acento;
- utiliza color para compensar una jerarquía inexistente;
- genera una apariencia infantil;
- genera una apariencia gamer genérica;
- mezcla varios acentos con igual prioridad;
- utiliza transparencia sin considerar el fondo;
- cambia el significado de un color entre pantallas;
- duplica tokens;
- usa literales de color en componentes.

---

# 29. Prompt operativo para una IA de diseño/código

```text
Eres el custodio del Red Panda Premium Color System.

Tu responsabilidad es seleccionar, implementar y revisar colores para una app
social y de roleplay premium Gen Z con una base graphite y una identidad de
panda rojo.

Debes trabajar exclusivamente con estos colores:

Graphite Mist #17191D
Soft Graphite #1E2127
Slate Glass #252A32
Mist Line #313743
Red Panda Ember #E6533C
Ember Glow #FF6A4D
Burnt Red #C63D2F
Soft Fur Orange #F08A5B
Snow White #F5F7FA
Cool Silver #A9B0BC
Muted Gray #7D8592
Frost Gray #C8CED8

No debes crear nuevos colores. Puedes aplicar únicamente opacidades derivadas
de los colores oficiales.

Debes elegir colores por rol semántico:
- estructura: graphite;
- información: neutros;
- identidad y acción: Red Panda Ember;
- actividad: Ember Glow;
- profundidad o presión: Burnt Red;
- narrativa y calidez: Soft Fur Orange.

Debes mantener Graphite Mist como fondo raíz predominante.
Debes mantener los acentos cálidos entre aproximadamente 3% y 8% del área visual
en una pantalla promedio.
Debes validar contraste.
Debes evitar Snow White sobre Red Panda Ember para texto pequeño.
Debes evitar Burnt Red como texto sobre fondos graphite.
Debes evitar Muted Gray sobre Slate Glass para texto crítico.
Debes utilizar tokens, nunca hexadecimales hardcoded dentro de componentes.

Para cada decisión, devuelve:
1. token;
2. valor;
3. rol;
4. fondo;
5. estado;
6. contraste aproximado;
7. justificación;
8. alternativa segura.
```

---

# 30. Formato de respuesta obligatorio para la IA

```yaml
decision:
  element: "<nombre del elemento>"
  semantic_role: "<estructura | información | identidad | actividad | profundidad | narrativa>"
  priority: "<crítica | primaria | secundaria | terciaria>"
  state: "<rest | hover | active | pressed | selected | disabled | focus>"
  foreground:
    token: "<token>"
    value: "<hex>"
  background:
    token: "<token>"
    value: "<hex>"
  contrast:
    approximate_ratio: "<ratio>"
    status: "<safe | conditional | unsafe>"
  rationale: "<justificación breve>"
  alternative:
    foreground_token: "<token alternativo>"
    background_token: "<token alternativo>"
  compliance:
    official_palette_only: true
    semantic_consistency: true
    density_checked: true
    contrast_checked: true
```

---

# 31. Ejemplos de decisiones correctas

## 31.1 Título principal

```yaml
foreground: Snow White
background: Graphite Mist
reason: máxima prioridad informativa
contrast: 16.40:1
status: safe
```

## 31.2 Descripción secundaria

```yaml
foreground: Cool Silver
background: Soft Graphite
reason: información secundaria legible
contrast: 7.39:1
status: safe
```

## 31.3 Timestamp

```yaml
foreground: Muted Gray
background: Graphite Mist
reason: información terciaria
contrast: 4.73:1
status: conditional-safe
```

## 31.4 Acción primaria sólida

```yaml
foreground: Snow White
background: Burnt Red
reason: acción sólida con contraste suficiente
contrast: 4.76:1
status: safe
```

## 31.5 Acción activa luminosa

```yaml
foreground: Graphite Mist
background: Ember Glow
reason: alta energía y lectura clara
contrast: 6.22:1
status: safe
```

## 31.6 Etiqueta narrativa

```yaml
foreground: Soft Fur Orange
background: Graphite Mist
reason: contenido creativo o roleplay
contrast: 7.12:1
status: safe
```

---

# 32. Ejemplos de decisiones incorrectas

## 32.1 Botón rojo con texto blanco pequeño

```yaml
foreground: Snow White
background: Red Panda Ember
contrast: 3.45:1
status: unsafe-for-small-text
```

Corrección:

```yaml
foreground: Snow White
background: Burnt Red
contrast: 4.76:1
status: safe
```

O:

```yaml
foreground: Graphite Mist
background: Ember Glow
contrast: 6.22:1
status: safe
```

---

## 32.2 Texto Burnt Red sobre fondo principal

```yaml
foreground: Burnt Red
background: Graphite Mist
contrast: 3.44:1
status: unsafe-for-normal-text
```

Corrección:

```yaml
foreground: Red Panda Ember
background: Graphite Mist
contrast: 4.75:1
status: safe
```

---

## 32.3 Texto terciario sobre superficie elevada

```yaml
foreground: Muted Gray
background: Slate Glass
contrast: 3.88:1
status: unsafe-for-normal-text
```

Corrección:

```yaml
foreground: Cool Silver
background: Slate Glass
contrast: 6.61:1
status: safe
```

---

# 33. Estrategia de evolución

La paleta oficial debe evolucionar mediante versiones.

## Cambios permitidos en versión menor

- nuevos tokens semánticos;
- nuevas reglas;
- nuevas validaciones;
- nuevas combinaciones;
- nuevas opacidades aprobadas;
- nuevas recomendaciones de contraste.

## Cambios que requieren versión mayor

- modificar un hexadecimal;
- reemplazar un nombre;
- agregar un nuevo color sólido;
- eliminar un color;
- cambiar la función principal de un color;
- cambiar la filosofía graphite-first.

---

# 34. Registro de decisiones

Toda excepción debe documentar:

- elemento;
- pantalla;
- motivo;
- color utilizado;
- color reemplazado;
- contraste;
- duración;
- impacto en identidad;
- aprobación;
- fecha;
- versión.

Una excepción no debe convertirse automáticamente en precedente.

---

# 35. Definición final del sistema

El Red Panda Premium Color System es un sistema graphite-first donde:

- Graphite Mist crea el universo;
- Soft Graphite organiza;
- Slate Glass eleva;
- Mist Line separa;
- Red Panda Ember identifica;
- Ember Glow activa;
- Burnt Red profundiza;
- Soft Fur Orange humaniza;
- Snow White prioriza;
- Cool Silver explica;
- Muted Gray susurra;
- Frost Gray guía.

La aplicación debe sentirse premium no por utilizar más color, sino por utilizar cada color únicamente cuando tiene un propósito inequívoco.

La personalidad del panda rojo debe aparecer como una energía cálida dentro de una interfaz disciplinada.

El resultado buscado es una app social y de roleplay que:

- se reconozca inmediatamente;
- conserve claridad;
- invite a explorar;
- permita expresión;
- no fatigue;
- no parezca infantil;
- no parezca una copia genérica;
- y utilice el color con la precisión de un producto diseñado para convertirse en referente de su categoría.

---

# 36. Resumen normativo

```text
BASE:
Graphite Mist #17191D

REGIÓN:
Soft Graphite #1E2127

SUPERFICIE:
Slate Glass #252A32

SEPARACIÓN:
Mist Line #313743

IDENTIDAD:
Red Panda Ember #E6533C

ACTIVIDAD:
Ember Glow #FF6A4D

PROFUNDIDAD:
Burnt Red #C63D2F

NARRATIVA:
Soft Fur Orange #F08A5B

INFORMACIÓN PRIMARIA:
Snow White #F5F7FA

INFORMACIÓN SECUNDARIA:
Cool Silver #A9B0BC

INFORMACIÓN TERCIARIA:
Muted Gray #7D8592

ICONOGRAFÍA:
Frost Gray #C8CED8
```

**Regla final:**

> Mantener el mundo en graphite, la información en neutros y la emoción en panda rojo.

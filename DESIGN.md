# DESIGN.md — Demetrius Grupo Inmobiliario

Guía visual del sitio para cualquier persona o IA que trabaje en él. **Describe lo que ya existe**: no es una propuesta de rediseño.
Formato inspirado en DESIGN.md (Google Stitch / awesome-design-md), pero con los valores reales de `css/estilos.css`.

> Archivo interno: no se publica (bloqueado con 404 en `netlify.toml` y `.htaccess`, igual que `CLAUDE.md`).
> Si este archivo y el CSS no coinciden, **manda el CSS**: corrige este archivo.

---

## 1. Personalidad

- Inmobiliaria **de lujo** en la Zona Metropolitana de Guadalajara: sobria, elegante, cálida.
- Fotos grandes de las propiedades, mucho negro y hueso, acentos dorados. Nada chillón, nada "tecnológico".
- Movimiento discreto, de "acabado Apple": entradas suaves, botones que se hunden un poco al tocarlos.

## 2. Reglas que no se rompen (resumen de `CLAUDE.md` §2)

1. **No se cambian textos, tipografías ni colores.** Solo se agrega contenido cuando el usuario lo pide.
2. **No se renombran las fotos**: se usan con su nombre original (espacios, comas, emojis y errores de dedo incluidos).
3. **Nada de estilos ni scripts en línea** (la CSP los bloquea) y **nada de `innerHTML`**: el DOM se arma con `el()` y se limpia con `limpiar()`.
4. No usar plantillas o estilos de otras marcas (no copiar el DESIGN.md de Airbnb, Apple, etc.).

## 3. Color (`:root` de `css/estilos.css`)

| Variable | Valor | Uso |
|---|---|---|
| `--negro` | `#0D0D0D` | Fondos oscuros (encabezado con vidrio, pie, portadas), títulos sobre claro |
| `--negro-suave` | `#1A1A1A` | Variantes de fondo oscuro |
| `--dorado` | `#C9A961` | Bordes, subrayados, anillos de foco, íconos |
| `--dorado-claro` | `#E4CD8F` | Texto dorado sobre negro, barras del ☰, final de degradados |
| `--dorado-oscuro` | `#8A6E2F` | Texto dorado sobre claro (`.eyebrow`, `.prop-cta`), inicio de degradados |
| `--hueso` | `#F8F6F2` | Fondo general de la página |
| `--grafito` | `#3A3A3A` | Texto de párrafos |
| `--grafito-suave` | `#6b6560` | Texto secundario |

- Botón principal: degradado `linear-gradient(120deg, var(--dorado-oscuro), var(--dorado-claro))` con texto negro.
- Encabezado al bajar: `rgba(13,13,13,.82)` con `backdrop-filter: saturate(180%) blur(20px)` y borde `rgba(201,169,97,.25)`.
- WhatsApp conserva su verde de marca solo en el botón flotante.
- **No agregar colores nuevos.** Si hace falta una transparencia, se usa uno de estos en `rgba()`.

## 4. Tipografía

| Uso | Fuente | Pesos cargados |
|---|---|---|
| Títulos (`h1`, `h2`, `h3`, `.serif`, precios) | **Playfair Display** | 500, 600, 700, 900 |
| Texto, botones, etiquetas | **Montserrat** | 300, 400, 500, 600, 700 |

- Se cargan desde Google Fonts (única fuente externa de estilos permitida por la CSP).
- Títulos de sección (`.section-head h2`): 2.3rem, peso 600, negro (1.7rem en celular).
- Antetítulo (`.eyebrow`): 0.72rem, MAYÚSCULAS, `letter-spacing:.28em`, dorado oscuro, con una rayita antes.
- Botones y enlaces de acción: MAYÚSCULAS, `letter-spacing:.08em`, peso 600–700.
- En la portada, una parte del título va en dorado claro ("Estilo de Vida").

## 5. Forma, sombra y movimiento

| Variable | Valor | Uso |
|---|---|---|
| `--radius-card` | `14px` | Tarjetas, buscador, modales |
| `--radius-ui` | `10px` | Botones, chips, campos |
| `--shadow-soft` | `0 1px 2px rgba(13,13,13,.04), 0 12px 32px rgba(13,13,13,.08)` | Tarjetas en reposo |
| `--shadow-lift` | `0 2px 6px rgba(13,13,13,.05), 0 30px 60px rgba(13,13,13,.14)` | Tarjetas al pasar el mouse |
| `--ring-dorado` | `0 0 0 3px rgba(201,169,97,.2)` | Foco de campos |
| `--ease-apple` | `cubic-bezier(0.22, 1, 0.36, 1)` | Entradas y elevaciones (0.45–0.6 s) |
| `--ease-press` | `cubic-bezier(0.2, 0, 0, 1)` | Botones al presionarlos |

- Animar solo `transform`, `opacity`, colores y sombras; **nunca `transition: all`**.
- `prefers-reduced-motion: reduce` apaga las animaciones (regla global al final de `estilos.css`).

## 6. Componentes

- **Encabezado** (`header`): fijo; transparente arriba y vidrio oscuro (`.is-scrolled`) al bajar más de 10 px. Logo a la izquierda, menú, íconos redondos de redes (34 px; 30 px en celular) y ☰ desde 1339 px hacia abajo. En celular se ocultan Instagram y TikTok desde 480 px y también «Iniciar sesión» desde 380 px (regla compartida en `estilos.css`).
- **Portada** (`.hero`): foto a pantalla completa (`mesa-vista-013.jpg.webp`, precargada), degradado oscuro, antetítulo, título serif grande y buscador blanco con 5 campos.
- **Botones**: `.cta-btn` (degradado dorado, texto negro), `.btn-outline` (borde dorado, texto dorado claro, sobre fondo oscuro), `.chip` (filtros del catálogo).
- **Tarjeta de propiedad** (`.prop-card`): blanca, borde `rgba(58,58,58,.08)`, `--radius-card`, `--shadow-soft`; foto arriba, etiqueta de tipo, zona, título serif, datos cortos (rec., baños, m²), precio en Playfair y enlace `.prop-cta` («Ver ficha →» / «Me interesa →») en dorado oscuro subrayado.
- **Tarjeta destacada** (`.prop-destacada`): a todo lo ancho (hoy solo el Edificio Luviano), con opciones de venta y renta.
- **Vendida / Rentada**: foto en `grayscale(.9) brightness(.58)` y **banda dorada en diagonal** (`.sello-vendida`, −14°, bordes negros, letras de 1.15rem con `letter-spacing:.45em`). CTA «Quiero algo similar →».
- **Botones flotantes**: WhatsApp (58 px, verde) y llamada (52 px, negro) a la derecha, centrados en la misma línea; en celular ambos a 18 px de la orilla. Si cambia uno, cambia el otro.
- **Modales** (`dialog.legal-modal`): fondo hueso, `--radius-card`, `overscroll-behavior: contain`; en celular salen desde abajo.
- **Aviso de cookies**: tarjeta oscura abajo, con «Rechazar» (contorno) y «Aceptar» (dorado).
- **Barra inferior en celular**: «Agendar cita» (dorado) y «Llamar a oficina» (contorno), alto `--mbar-h` (68 px).

## 7. Diseño adaptable

| Corte | Qué pasa |
|---|---|
| ≥ 1820 px | Encabezado completo |
| 1340–1819 px | Encabezado compacto (sin «Agendar cita» abajo de 1560) |
| ≤ 1339 px | Menú ☰ |
| ≤ 980 px | Columnas pasan a una; video de 720p en Yéucate |
| ≤ 640 px | Celular: barra inferior, buscador en una columna, flotantes a 18 px |
| ≤ 480 px | Se ocultan Instagram y TikTok |
| ≤ 380 px | Se oculta también «Iniciar sesión» |

- Probar siempre en 1440, 1280, 1024, 390 y 360 px, sin desbordamiento horizontal.
- Respetar `env(safe-area-inset-*)` en todo lo que va pegado a la orilla de abajo.

## 8. Accesibilidad (lo que ya se cumple y debe mantenerse)

- Enlace «Saltar al catálogo», un solo `h1` por página y títulos en orden.
- Botones de solo ícono con `aria-label`; sus SVG con `aria-hidden="true"`.
- Todas las fotos con `alt`, `width` y `height`; `loading="lazy"` abajo del pliegue.
- Foco visible con `:focus-visible` (anillo dorado); nunca `outline: none` sin reemplazo.
- Áreas táctiles de al menos 44 px en celular (☰ y «Ver ficha» usan un pseudo-elemento invisible).
- Los textos nuevos llevan `data-i18n` y su traducción en `js/i18n-en.js`.

## 9. Qué NO hacer

- No cambiar textos, fuentes ni colores; no agregar fuentes, colores ni sombras nuevas.
- No meter efectos "tecnológicos" (shaders, 3D, partículas) ni fotos de banco que parezcan de la propiedad.
- No usar `style="…"`, `<script>` en línea, `innerHTML` ni librerías nuevas sin revisar la CSP.
- No renombrar ni recomprimir fotos fuera de las reglas de `CLAUDE.md` §3.

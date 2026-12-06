# 🎨 Guía de Marca, Prompts de IA y Códigos SVG para Logos — FurgoKid

Este documento contiene los **Prompts para DALL-E 3 / Midjourney v6.0**, la **Paleta de Colores de Marca** y el **Código SVG Vectorial** para generar los logos oficiales de FurgoKid (Icono de la App, Ícono Adaptativo de Android, Splash Screen y Favicon).

---

## 🎨 Paleta de Colores Oficiales (Brand Palette)

| Nombre del Color               | Código Hex            | Uso Principal                                     |
| :----------------------------- | :-------------------- | :------------------------------------------------ |
| **Amarillo Furgón (Primary)**  | `#FFB703` / `#FFC107` | Furgón escolar, botones primarios, destacado.     |
| **Azul Seguridad (Accent)**    | `#2196F3` / `#1976D2` | Encabezados, confianza, escudos de protección.    |
| **Verde Entrega Ok (Success)** | `#4CAF50`             | Badge 'En Vivo', confirmación de PIN, estados OK. |
| **Blanco Nieve (Background)**  | `#FFFFFF`             | Fondo limpio, contraste de ícono.                 |
| **Gris Antracita (Text/Dark)** | `#212529`             | Tipografía principal y sombras suaves.            |

---

## 🤖 Prompts para Generar el Logo con Inteligencia Artificial

Copia y pega estos prompts directamente en **ChatGPT (DALL-E 3)**, **Midjourney v6** o **Canva Magic Media**:

### Prompt 1: Ícono de App Moderno (DALL-E 3 / ChatGPT)

```text
Create a modern, clean, vector-style mobile app icon for an app named 'FurgoKid', a school transport tracking app.
Design features: A friendly yellow school bus combined with a location GPS pin and a subtle protective shield outline.
Style: Flat design, minimalistic, vibrant colors, soft rounded corners, bright yellow (#FFC107) and warm sky blue (#2196F3) accents, clean white background, high contrast, professional app store icon style, 8k resolution, no text.
```

### Prompt 2: Logo Vectorial Versión Midjourney v6.0

```text
/imagine prompt: Minimalist app icon logo for 'FurgoKid', cute yellow school transport bus merged with a sleek GPS location map pin icon, flat vector art, vibrant yellow #FFB703 and safety blue background, rounded rectangle frame, clean geometric lines, professional mobile UI graphic --ar 1:1 --v 6.0 --no text 3d realism render
```

---

## 📄 Código SVG Oficial (Vectorial Escalable)

Puedes copiar este código SVG en cualquier editor vectorial (Figma, Illustrator, Inkscape) o convertirlo a PNG de alta resolución (`1024x1024`) en **[SVGtoPNG.com](https://svgtopng.com/)**:

### 1. Logo Vectorial Completo (`logo.svg`)

```xml
<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 512 512" width="100%" height="100%">
  <defs>
    <linearGradient id="bgGrad" x1="0%" y1="0%" x2="100%" y2="100%">
      <stop offset="0%" stop-color="#2196F3"/>
      <stop offset="100%" stop-color="#1976D2"/>
    </linearGradient>
    <linearGradient id="busGrad" x1="0%" y1="0%" x2="0%" y2="100%">
      <stop offset="0%" stop-color="#FFD166"/>
      <stop offset="100%" stop-color="#FFB703"/>
    </linearGradient>
  </defs>

  <!-- Fondo Redondeado -->
  <rect width="512" height="512" rx="112" fill="url(#bgGrad)"/>

  <!-- PIN GPS de Fondo -->
  <path d="M 256 64 C 180 64 120 124 120 200 C 120 290 256 432 256 432 C 256 432 392 290 392 200 C 392 124 332 64 256 64 Z" fill="rgba(255,255,255,0.2)"/>

  <!-- Furgón Escolar -->
  <rect x="156" y="160" width="200" height="180" rx="30" fill="url(#busGrad)"/>

  <!-- Parabrisas -->
  <rect x="180" y="184" width="152" height="60" rx="12" fill="#E0F7FA"/>

  <!-- Luces / Faros -->
  <circle cx="186" cy="290" r="14" fill="#FFF"/>
  <circle cx="326" cy="290" r="14" fill="#FFF"/>

  <!-- Parrilla -->
  <rect x="216" y="280" width="80" height="20" rx="6" fill="#333"/>
  <line x1="236" y1="280" x2="236" y2="300" stroke="#FFF" stroke-width="3"/>
  <line x1="256" y1="280" x2="256" y2="300" stroke="#FFF" stroke-width="3"/>
  <line x1="276" y1="280" x2="276" y2="300" stroke="#FFF" stroke-width="3"/>

  <!-- Ruedas -->
  <rect x="176" y="340" width="36" height="24" rx="8" fill="#212529"/>
  <rect x="300" y="340" width="36" height="24" rx="8" fill="#212529"/>

  <!-- Escudo / Check de Seguridad -->
  <circle cx="256" cy="116" r="28" fill="#4CAF50"/>
  <path d="M 244 116 L 252 124 L 268 108" stroke="#FFF" stroke-width="6" stroke-linecap="round" stroke-linejoin="round" fill="none"/>
</svg>
```

---

## 📐 Especificaciones de Archivos para la App (`assets/`)

Para reemplazar las imágenes en el proyecto de Expo antes del build de producción:

1. **`assets/icon.png`:** `1024 x 1024 px` (PNG transparente o con fondo sólido).
2. **`assets/adaptive-icon.png`:** `1024 x 1024 px` (Furgón + Pin sobre fondo transparente, para que Android aplique su máscara dinámica).
3. **`assets/splash.png`:** `1242 x 2436 px` (Logo de FurgoKid centrado con fondo blanco `#FFFFFF`).
4. **`assets/favicon.png`:** `48 x 48 px` (Icono compacto para web).

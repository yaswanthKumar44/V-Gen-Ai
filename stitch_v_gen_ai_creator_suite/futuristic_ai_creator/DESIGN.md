---
name: Futuristic AI Creator
colors:
  surface: '#131318'
  surface-dim: '#131318'
  surface-bright: '#39383e'
  surface-container-lowest: '#0e0e13'
  surface-container-low: '#1b1b20'
  surface-container: '#1f1f25'
  surface-container-high: '#2a292f'
  surface-container-highest: '#35343a'
  on-surface: '#e4e1e9'
  on-surface-variant: '#c0c7d6'
  inverse-surface: '#e4e1e9'
  inverse-on-surface: '#303036'
  outline: '#8a919f'
  outline-variant: '#404753'
  surface-tint: '#a5c8ff'
  primary: '#a5c8ff'
  on-primary: '#00315f'
  primary-container: '#2792ff'
  on-primary-container: '#002a53'
  inverse-primary: '#005faf'
  secondary: '#d1bcff'
  on-secondary: '#3d0090'
  secondary-container: '#6800ec'
  on-secondary-container: '#d4c0ff'
  tertiary: '#28dfb5'
  on-tertiary: '#00382b'
  tertiary-container: '#00a483'
  on-tertiary-container: '#003025'
  error: '#ffb4ab'
  on-error: '#690005'
  error-container: '#93000a'
  on-error-container: '#ffdad6'
  primary-fixed: '#d4e3ff'
  primary-fixed-dim: '#a5c8ff'
  on-primary-fixed: '#001c3a'
  on-primary-fixed-variant: '#004786'
  secondary-fixed: '#eaddff'
  secondary-fixed-dim: '#d1bcff'
  on-secondary-fixed: '#24005b'
  on-secondary-fixed-variant: '#5700c8'
  tertiary-fixed: '#55fcd0'
  tertiary-fixed-dim: '#28dfb5'
  on-tertiary-fixed: '#002118'
  on-tertiary-fixed-variant: '#00513f'
  background: '#131318'
  on-background: '#e4e1e9'
  surface-variant: '#35343a'
typography:
  h1:
    fontFamily: Inter
    fontSize: 24px
    fontWeight: '700'
    lineHeight: 32px
    letterSpacing: -0.02em
  h2:
    fontFamily: Inter
    fontSize: 18px
    fontWeight: '600'
    lineHeight: 24px
    letterSpacing: -0.01em
  body-md:
    fontFamily: Inter
    fontSize: 14px
    fontWeight: '400'
    lineHeight: 20px
    letterSpacing: 0em
  label-sm:
    fontFamily: Inter
    fontSize: 12px
    fontWeight: '500'
    lineHeight: 16px
    letterSpacing: 0.05em
rounded:
  sm: 0.25rem
  DEFAULT: 0.5rem
  md: 0.75rem
  lg: 1rem
  xl: 1.5rem
  full: 9999px
spacing:
  base: 4px
  xs: 4px
  sm: 8px
  md: 16px
  lg: 24px
  xl: 32px
  gutter: 16px
  margin: 20px
---

## Brand & Style

This design system is built on a **Deep Futuristic Dark** aesthetic, blending **Glassmorphism** with **Corporate Modern** structures. The brand personality is professional yet high-tech, designed to evoke a sense of creative power and viral potential. The interface prioritizes deep blacks and navy tones to allow the vibrant neon accents and user content to take center stage.

The target audience consists of digital-native creators who expect high-performance tools that feel both advanced and accessible. The UI should evoke a sense of "intelligence behind the glass," utilizing subtle glows, translucent layers, and sharp gradients to signify AI-driven capabilities.

## Colors

The palette is anchored in a monochromatic dark base (`#0A0A0F`) to provide infinite depth. Vibrancy is introduced through high-energy accents: **Electric Blue** for primary actions and **Violet** for secondary creative features. 

The primary gradient is the signature "AI Pulse," used to represent active processing and premium features. Surface colors use a slightly lighter navy-blue tint to differentiate layers without breaking the deep-space atmosphere. All semantic colors are highly saturated to ensure they remain legible against the dark backdrop.

## Typography

This design system utilizes **Inter** exclusively to maintain a systematic, utilitarian, and tech-focused feel. 

- **Headlines (H1, H2):** Bold and SemiBold weights are used for clear hierarchy. Tight letter spacing on H1 adds a modern, editorial look.
- **Body:** Set at 14px for optimal density on mobile screens, providing enough room for complex video editing toolbars.
- **Labels:** Used for navigation and small metadata, often set in medium weight to maintain legibility at small scales.

## Layout & Spacing

This design system employs a **Fluid Grid** model optimized for mobile devices. It relies on a 4px baseline grid to ensure all elements align harmoniously.

- **Margins:** A standard 20px side margin is used for primary content containers.
- **Gutters:** 16px spacing between cards and grid items.
- **Safe Areas:** Strict adherence to mobile safe areas, especially for the 5-tab navigation bar and floating action buttons to ensure thumb-reachability.

## Elevation & Depth

Hierarchy is achieved through **Tonal Layering** and **Glassmorphism**. Rather than traditional shadows, this design system uses:

1.  **Luminous Borders:** 1px inner borders (strokes) with low-opacity white or blue to define card edges against the dark background.
2.  **Backdrop Blurs:** Modals and navigation bars use a 20px blur with a semi-transparent surface color (`#1A1A2E` at 80% opacity).
3.  **Glows:** Primary buttons and active AI states utilize a soft outer glow (drop shadow with 12px blur) using the primary Electric Blue color at 30% opacity.

## Shapes

The shape language follows Material Design 3 guidelines with a consistent **12px border-radius** for most interactive components.

- **Buttons & Cards:** 12px (rounded-lg) creates a friendly yet professional appearance.
- **Small Chips:** 8px (rounded-md) for secondary tags.
- **Floating Action Buttons (FAB):** Fully rounded (pill-shaped) to distinguish them as the primary trigger for AI actions.

## Components

### Bottom Navigation Bar (5-Tab)
- **Structure:** 5 evenly spaced destinations.
- **Visuals:** Semi-transparent background blur (Glassmorphism). Active states use the Primary Electric Blue for the icon and a small 4px dot indicator underneath. 
- **Icons:** Material Symbols Rounded.

### Floating Action Button (FAB)
- **Visuals:** High-contrast linear gradient (`#1E90FF` to `#7B2FFF`).
- **Placement:** Anchored to the bottom right or center-docked within the nav bar.
- **Effect:** Subtle pulse animation when the AI is "ready" to generate.

### AI Tool Cards
- **Structure:** Features a 1:1 or 16:9 preview area, a title (H2), and a brief description (Body).
- **Style:** Background color `#16213E` with a 1px border. 
- **Interactive State:** On tap, the border transitions to the Electric Blue gradient. 

### Buttons & Inputs
- **Primary Button:** Gradient background with white text (Bold).
- **Secondary Button:** Outlined with 1px Electric Blue, transparent fill.
- **Input Fields:** `#1A1A2E` fill, 12px radius, with active states highlighted by a Violet glow.
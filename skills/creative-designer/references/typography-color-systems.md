# Typography, Color Tokens & Spacing Systems

All font recommendations use **100% free open-source fonts** (Google Fonts / Fontsource SIL OFL).

## 1. Curated Font Pairings by Archetype

| Archetype | Display / Headings | Body UI | Mono / Metadata | Notes |
| :--- | :--- | :--- | :--- | :--- |
| **Marketing / Editorial** | `Instrument Serif` or `Fraunces` | `Plus Jakarta Sans` or `DM Sans` | `JetBrains Mono` | Warm authority; italic serif accents on key hero words |
| **Modern SaaS** | `Plus Jakarta Sans` or `Inter` | `Inter` | `JetBrains Mono` | Clean geometric precision; tight display tracking `-0.025em` |
| **Developer Tool / Infra** | `Space Grotesk` or `Geist` | `Geist` or `Inter` | `Geist Mono` or `JetBrains Mono` | Mechanical precision; crisp 1px dividers & code blocks |
| **Admin Dashboard** | `Inter` | `Inter` | `IBM Plex Mono` | Enable `font-variant-numeric: tabular-nums` on all metrics/tables |
| **Creative Portfolio** | `Syne` or `Playfair Display` or `Archivo` | `DM Sans` or `Manrope` | `Space Mono` | Strong scale ratio between H1 (`clamp(2.75rem, 6vw, 5.5rem)`) and metadata |
| **E-commerce** | `Outfit` or `Cormorant Garamond` | `DM Sans` or `Inter` | `JetBrains Mono` | Match editorial serif for luxury/fashion, clean sans for tech/gear |

## 2. Modular Type Scale & Rhythm

- **Hero Display (H1):** `clamp(2.5rem, 5vw, 4.5rem)`, `line-height: 1.04`, `letter-spacing: -0.03em`, `font-weight: 600–700`.
- **Section Heading (H2):** `clamp(1.75rem, 3vw, 2.75rem)`, `line-height: 1.12`, `letter-spacing: -0.02em`.
- **Subheading / Card Title (H3):** `1.125rem–1.375rem`, `line-height: 1.3`.
- **Body:** `1rem` (`16px`) marketing / `0.875rem–0.9375rem` (`14–15px`) dense SaaS/dashboards, `line-height: 1.55–1.65`, `max-width: 65ch` for long prose.
- **Eyebrow / Metadata:** `0.75rem` (`12px`), uppercase `letter-spacing: 0.08em`, muted ink, never low-contrast illegible gray.

## 3. Semantic Color Token Architecture

Always define CSS custom properties in `:root` / `.dark` so themes stay consistent and refactorable:

```css
:root {
  --bg: oklch(0.985 0.004 95);        /* Warm paper canvas */
  --surface: oklch(0.96 0.006 95);    /* Secondary band/card */
  --surface-elevated: oklch(1 0 0);   /* Interactive popover/card */
  --text: oklch(0.18 0.01 260);       /* Primary ink (>= 12:1 on bg) */
  --text-muted: oklch(0.45 0.015 260);/* Secondary copy (>= 5.5:1 on bg) */
  --border: oklch(0.89 0.008 95);     /* Crisp 1px hairline */
  --accent: oklch(0.55 0.18 250);     /* Intentional single brand accent */
  --accent-fg: oklch(0.99 0 0);       /* High-contrast text on accent */
}
```

### Distinct Palette Archetypes (Alternatives to Generic Purple)
1. **Editorial Stone & Forest:** Warm ivory (`#F8F7F4`), deep charcoal (`#161816`), forest emerald accent (`#14532D` / `#166534`), warm sand border (`#E5E2DC`).
2. **Obsidian Technical:** Deep graphite (`#0A0B0E`), surface (`#12141A`), crisp zinc ink (`#F4F4F5`), electric amber or cobalt accent (`#F59E0B` or `#3B82F6`).
3. **Swiss Ink & Vermilion:** Pure paper (`#FBFBF9`), carbon black (`#111111`), architectural grid lines (`#E4E4E0`), single vermilion/terracotta accent (`#D94826`).
4. **Nordic Slate & Teal:** Cool mist (`#F6F8FA`), deep slate (`#0F172A`), muted teal (`#0D9488`), slate hairlines (`#E2E8F0`).

## 4. Spacing & Section Transition Rules

- **Strict Scale:** `4, 8, 12, 16, 24, 32, 48, 64, 96, 128px`.
- **Section Transitions:** Alternate surface tone (`--bg` ↔ `--surface`), introduce `1px` full-bleed hairline rules with corner/column markers, or shift grid column proportions (e.g., 1-col centered intro → 12-col asymmetric 5/7 split → 3-col proof strip) to maintain visual momentum.

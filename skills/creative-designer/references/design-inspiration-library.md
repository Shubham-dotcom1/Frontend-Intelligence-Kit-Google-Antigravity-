# Design Inspiration Library (13 Curated Pattern Categories)

Synthesized design principles and structural observations inspired by `styles.refero.design`, `landing.love`, `webild.io`, `motionsites.ai`, `21st.dev`, `footer.design`, and `cta.gallery`. Store principles only—never copy proprietary assets, brand copy, or source code.

## 1. Premium SaaS Design
- **Principles:** Whisper-quiet neutral surfaces (`#FAFAFA` / `#0B0D10`), crisp `1px` structural borders, real product UI screenshots or interactive mini-sandboxes instead of abstract illustrations, clear visual separation between marketing proof and interactive product views.
- **Patterns:** Bento feature grids mixing 2-col interactive demos with 1-col concise specs; calm monochromatic logo strips; billing toggle pricing with honest feature differentiation.

## 2. Creative Portfolios
- **Principles:** Work-first framing (show real projects within the first viewport), bold typographic scale contrast (large display title vs crisp 12px uppercase metadata), disciplined whitespace that frames imagery like a gallery wall.
- **Patterns:** Asymmetric 2-column project grids with staggered vertical offsets, hover title/media swaps, case-study headers with Role / Year / Outcome strips, minimal 2-link contact footer.

## 3. Minimalist Websites
- **Principles:** Elimination of ornamental borders, shadows, and badges; meaning carried by proportion, alignment, typography weight contrast, and single-accent discipline.
- **Patterns:** Swiss 12-column grid with visible hairline dividers, generous left-aligned typographic columns, single crisp CTA, calm monochrome photography.

## 4. Dark Interfaces
- **Principles:** Never use pure `#000000` everywhere or muddy `#333` grays; layer 3–4 calibrated obsidian/slate elevation steps (`#09090B` → `#111115` → `#18181D`), use subtle top-edge inner highlights (`border-white/10`) for depth, desaturate bright accents so they don't vibrate on dark surfaces.
- **Patterns:** Technical developer grids, crisp syntax-highlighted code stages, radial spotlight focal zones behind interactive widgets (not overpowering text readability).

## 5. Light Interfaces
- **Principles:** Use warm off-white/stone/ivory canvases (`#FCFCFA`, `#F7F6F2`, `#F8FAFC`) rather than sterile clinical `#FFFFFF` on every surface; build contrast through deep ink (`#111315`) and subtle tinted card surfaces (`#F2F1EC`).
- **Patterns:** Editorial high-contrast black-on-warm-paper heroes, soft hairline dividers, crisp dark-ink primary buttons (`#111315` with `#FFFFFF` text) for authoritative CTAs.

## 6. Modern Landing Pages
- **Principles:** Establish value in <3 seconds above the fold; alternate section density (wide hero → compact trust bar → interactive product tab → deep comparison/proof → objection-crushing FAQ → sharp final CTA).
- **Patterns:** Interactive "click-a-tab to switch product view" sections, side-by-side "Before / After" or "Old Way / New Way" clarity tables, sticky narrative + scrolling feature proof.

## 7. Interactive Websites
- **Principles:** Interactivity must reward curiosity without blocking navigation or usability. Every interactive widget needs immediate visual feedback (<100ms) and clear affordance (cursor, hover state, or hint label).
- **Patterns:** Live configurable playgrounds (sliders, theme switches, live filter chips), cursor-responsive bento cards, interactive calculators/ROI estimators.

## 8. Scroll-Driven Storytelling
- **Principles:** Pacing over spectacle. Alternate calm reading beats with sticky visual anchors; never hijack scroll inertia unpredictably or trap touch users.
- **Patterns:** Sticky right-hand visual stage paired with left-hand numbered narrative steps; progressive SVG diagram reveal as user scrolls; chapter progress rail.

## 9. Animated Backgrounds
- **Principles:** Atmosphere, never distraction. Keep background luminance low-contrast relative to foreground text; pause off-screen loops; provide instant `prefers-reduced-motion` static fallback.
- **Patterns:** Subtle fading dot/grid textures masked around hero focal points, slow organic mesh/shader gradients at low opacity, fine noise/grain overlays (`opacity: 0.03–0.05`) for tactile print warmth.

## 10. Dashboard Design
- **Principles:** Clarity at a glance. Strict information hierarchy: Primary KPIs → Trend Visualization → Actionable Table/Queue. Never wrap every widget in heavy nested cards; align baselines cleanly.
- **Patterns:** Collapsible left sidebar + breadcrumb top bar + date/filter toolbar; sparklines inside KPI tiles; slide-over detail drawers so users inspect rows without losing table scroll position.

## 11. Navigation Patterns
- **Principles:** Predictable placement, 4–6 top-level links max on marketing sites, crisp active-state indicators, accessible mobile drawer (`Sheet`) with generous tap targets.
- **Patterns:** Sticky header transitioning from transparent to subtle blurred hairline bar after `24px` scroll; grouped mega-menus with brief 1-line link descriptions; `Cmd+K` search palette for docs/SaaS.

## 12. Footer Patterns (Inspired by `footer.design`)
- **Principles:** Treat the footer as the final brand impression, not a neglected link dump. Balance utility links with visual anchor weight.
- **Patterns:**
  - *Architectural Grid Footer:* Brand summary + newsletter left, 3–4 clean link columns right, bottom copyright/status bar.
  - *Wordmark Anchor Footer:* Clean 4-col sitemap above a massive full-width clipped/subtle brand wordmark at the bottom edge.
  - *Compact Editorial Footer:* Single horizontal band for portfolios/minimalist sites (Name, Email, 3 social links, Year).

## 13. CTA Patterns (Inspired by `cta.gallery`)
- **Principles:** Pair action with risk-reduction (e.g., "Free forever for open source" or "No credit card required") when truthful; make the button label outcome-oriented ("Start building" / "Explore live demo" rather than generic "Submit").
- **Patterns:** High-contrast inverted card band right above the footer; split CTA with mini-interactive preview or social proof quote; inline email/command copy bar directly inside the CTA block.

---
name: creative-designer
description: >-
  Visual direction, design system architecture, typography hierarchy, color
  palette engineering, and layout composition skill. Use before implementing UI
  components to establish an original, cohesive visual identity and avoid
  generic AI-generated aesthetics.
---

# Creative Designer

Produces a bespoke, coherent visual direction *before* a single component is coded. Ensures every interface looks crafted by an experienced product/editorial design team rather than a generic AI template.

## Pre-Implementation Visual Direction Workflow

Complete these 8 design decisions before `website-builder` writes code:

1. **Define Visual Direction & Mood:** Translate the project archetype and audience into 3 concrete aesthetic attributes (e.g., *Editorial Ink & Warm Paper*, *Precision Obsidian & Hairline Grid*, *High-Clarity Daylight SaaS*). Consult [design-inspiration-library.md](./references/design-inspiration-library.md) for category-specific layout principles.
2. **Establish Typography Hierarchy:** Choose a purposeful font pairing (never random defaults), define fluid display sizing (`clamp()`), strict body line-height (`1.5–1.65`), tight display tracking (`-0.02em` to `-0.04em`), and `tabular-nums` for numbers. See [typography-color-systems.md](./references/typography-color-systems.md).
3. **Select Semantic Color Tokens:** Build a complete surface/ink/border/accent token set (`--bg`, `--surface`, `--surface-elevated`, `--text`, `--text-muted`, `--border`, `--accent`, `--accent-fg`) with WCAG AA contrast (>= 4.5:1 body, >= 3:1 large text/UI).
4. **Define Spacing & Grid Rhythm:** Set a strict 4px/8px spacing scale, deliberate max-width containers (`1200px–1360px` marketing, fluid or `1440px` dashboards, `68ch` editorial reading), and intentional section density variation.
5. **Design a Distinctive Hero Section:** Avoid formulaic "centered H1 + 2 pills + blurred purple blob". Tailor the hero composition to the archetype (split product stage, editorial full-bleed typographic grid, terminal/code proof hero, or asymmetric showcase).
6. **Plan Section Transitions:** Connect sections using intentional surface shifts, hairline rules, sticky split frames, angled/masked reveals, or rhythm changes—never monotonous identical white boxes stacked endlessly.
7. **Enforce Component Consistency:** Lock border-radius personality (sharp `2px–4px` technical vs `8px–12px` modern SaaS vs `16px–24px` warm consumer), shadow/border discipline (prefer crisp 1px borders over muddy drop shadows), and button hierarchy (1 primary, 1 secondary, ghost/link).
8. **Design Responsive Adaptation:** Explicitly specify how grids, nav, tables, and hero compositions reflow at `1440px`, `1280px`, `768px`, and `390px`.

## Anti-AI-Slop Blacklist (Strictly Avoid)

- Generic dark-navy + purple/indigo/cyan gradient hero clichés.
- Gratuitous `backdrop-blur` glassmorphism cards on noisy backgrounds.
- Every card forced into oversized `rounded-2xl` boxes with drop shadows.
- Repetitive 3-column icon-in-a-circle feature grids stacked section after section.
- Random mismatched Google Fonts or thin unreadable weights on dark surfaces.
- Aimless decorative floating shapes, sparkles, or badges with zero information value.
- Weak visual hierarchy where eyebrow, H2, card title, and body compete at similar sizes.
- Giant empty padding gaps (`py-32` everywhere) that break reading continuity without purpose.

# Workflow, Handoffs, and Zero-Cost Constraints

## 1. Zero-Cost & Compliance Gate (₹0 Mandate)

Before recommending or installing any package, component, font, icon set, or GitHub repository, verify:

1. **Cost:** ₹0 forever for core usage in the project. No trial-only traps, no paywalled components, no credit-card-required free tiers.
2. **License:** Prefer `MIT`, `ISC`, `Apache-2.0`, or `BSD-2/3-Clause`. Check `GSAP` Standard "No Charge" license terms (commercial websites/apps allowed; competing no-code website builders prohibited) and `React Bits` MIT + Commons Clause terms (commercial websites/apps allowed; reselling component libraries prohibited).
3. **No Paid MCP / Paid APIs:** Never configure or require paid MCP servers (e.g., 21st.dev paid tiers, Aceternity Pro MCP, Vanta Pro MCP) or paid external APIs.
4. **No Proprietary Scraping:** Study design inspiration sites (`styles.refero.design`, `landing.love`, `webild.io`, `motionsites.ai`, `footer.design`, `cta.gallery`) for layout, hierarchy, and motion principles only. Never copy proprietary images, videos, SVGs, or copyrighted brand copy.

## 2. Full 8-Stage Pipeline (Substantial Tasks)

| Stage | Lead Skill | Required Output Before Advancing |
| :--- | :--- | :--- |
| 1. Research | `frontend-master` | Existing stack audit + archetype (A–H) + audience + functional requirements |
| 2. Creative Direction | `creative-designer` | Visual concept, font pairing, semantic color tokens, spacing/grid, section rhythm |
| 3. Component Discovery | `component-scout` | Verified free/OSS components, license check, dependency impact, GitHub eval (if needed) |
| 4. Architecture | `website-builder` | File/component structure, state/data flow, responsive & a11y plan preserving existing logic |
| 5. Implementation | `website-builder` | Clean modular React/Next.js/TS/Tailwind code with real content & states |
| 6. Animation | `motion-engineer` | Purposeful CSS/Motion/GSAP/SVG effects + `prefers-reduced-motion` support |
| 7. Browser Inspection | `visual-qa` | Live app launch + inspection at `1440px`, `1280px`, `768px`, `390px` + console/a11y/overflow check |
| 8. Visual Refinement | `visual-qa` + `website-builder` | Fix visual defects and re-verify rendered output before final report |

## 3. Lightweight Pipeline (Small / Targeted Edits)

When asked to fix a bug, polish a button, improve mobile responsiveness on one page, or add an isolated animation:
1. Inspect the existing files and `package.json`.
2. Apply only the relevant skill rules (`creative-designer` for visual tweaks, `motion-engineer` for animation tweaks, `website-builder` for code changes).
3. Run `visual-qa` on the affected viewports and interactive states.
4. Preserve all unrelated styles, routes, auth, and business logic.

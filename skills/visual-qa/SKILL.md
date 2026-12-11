---
name: visual-qa
description: >-
  Live browser visual inspection, responsive verification, accessibility,
  animation, and console-error QA skill. Use after building or modifying any
  website, dashboard, or UI component to run the app, inspect the actual
  rendered interface across 1440px, 1280px, 768px, and 390px viewports, and
  iteratively fix visual or behavioral defects.
---

# Visual QA

Verifies the actual rendered website in a real browser across desktop, laptop, tablet, and mobile viewports. **Never claim visual QA passed without inspecting the live rendered output.**

## Mandatory Testing Workflow

1. **Build / Start the Application:**
   - Check `package.json` scripts (`dev`, `build`, `start`, `preview`) and start the local server cleanly (respecting sandbox/host rules; if using Antigravity's `browser` subagent on Windows, verify server reachability appropriately).
   - Run typecheck/build (`tsc --noEmit` / `build`) so static errors don't mask runtime UI bugs.

2. **Inspect in a Real Browser:**
   - Delegate live visual inspection to Antigravity's `browser` subagent (or available local browser/Playwright tool if configured in the project).
   - **Limitation Honesty Rule:** If browser automation is unavailable or blocked in the active environment, run all available verification alternatives (build, SSR HTML checks, DOM/unit tests, CSS/layout checks) and **explicitly report the exact browser inspection limitation** to the user.

3. **Run All 12 Mandatory Checks** (detailed in [qa-verification-checklist.md](./references/qa-verification-checklist.md)):
   1. Rendered visual polish & hierarchy (spacing, alignment, contrast, no broken images/fonts).
   2. Navigation & links (header links, dropdowns, mobile drawer, footer links, active states).
   3. Interactive components (forms, modals, drawers, tabs, accordions, filters, theme toggles).
   4. Responsive behavior across all 4 required viewports:
      - **Desktop:** `1440px`
      - **Laptop:** `1280px`
      - **Tablet:** `768px`
      - **Mobile:** `390px`
   5. Animations & scroll behavior (smooth reveals, no stuck `opacity: 0` elements, `prefers-reduced-motion` safety).
   6. Browser console & network errors (zero React hydration mismatches, zero uncaught exceptions, zero 404 assets).
   7. Layout overflow (`document.documentElement.scrollWidth <= window.innerWidth` at every viewport).
   8. Accessibility (keyboard Tab focus visibility, `Escape` closing dialogs, semantic headings, ARIA labels, contrast).
   9. Loading states (skeletons, pending buttons, async transitions).
   10. Empty & error states (graceful fallback UI).
   11. Performance sanity (no janky main-thread frame drops, oversized unoptimized assets, or layout shift).
   12. Visual originality (no generic AI clichés or overlapping/clipped text).

4. **Iterative Refinement Loop:**
   - Log every visual or functional defect with viewport + selector/location + root cause.
   - Fix issues via `website-builder` / `motion-engineer` / `creative-designer`.
   - Re-inspect the rendered page in the browser until all major and moderate visual issues are resolved.

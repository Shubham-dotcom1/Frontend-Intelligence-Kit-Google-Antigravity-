---
name: component-scout
description: >-
  Free and open-source UI component research, license verification, and GitHub
  repository evaluation skill. Use when selecting UI primitives, marketing
  sections, dashboards, tables, interactive backgrounds, animated typography,
  or evaluating open-source React/Tailwind/Next.js components and GitHub repos.
---

# Component Scout

Discovers, audits, and adapts genuinely free, open-source UI components and GitHub engineering resources to match the project's architecture and visual direction.

## Non-Negotiable Rules

1. **Zero-Cost & License Verification:** Never recommend paid/Pro component tiers, paid MCPs, or subscription-locked templates. Always verify the exact license (`MIT`, `ISC`, `Apache-2.0`, or verified free commercial terms) in [free-sources-and-licenses.md](./references/free-sources-and-licenses.md).
2. **Never Claim Unverified Inspection:** Only describe a component's API, props, or implementation if you actually read its source code or reliable official documentation in the current session.
3. **Adapt, Never Copy Blindly:** Treat external components as structural starting points. Refactor tokens, spacing, typography, variants, and accessibility attributes to match `creative-designer`'s design system and the project's existing stack.
4. **Minimal Dependency Footprint:** Prefer copying lightweight Tailwind + Radix/Base UI / `shadcn/ui` primitives over adding heavy monolithic UI kits.

## Component Discovery Workflow

1. **Inspect Existing Stack First:** Check `package.json`, `components.json` (if `shadcn/ui` exists), Tailwind version (v3 vs v4), React version, and icon/animation packages already installed.
2. **Match Component Need to Library:** Consult [component-knowledge-library.md](./references/component-knowledge-library.md) across the 17 core UI categories (Heroes, Navbars, Headers, Footers, Pricing, Features, Testimonials, CTAs, Forms, Modals, Dashboards, Tables, Sidebars, Interactive Backgrounds, Animated Typography, Loading States, Empty States).
3. **Verify Free Tier & Dependencies:** Cross-check [free-sources-and-licenses.md](./references/free-sources-and-licenses.md) so no Pro-only block or incompatible peer dependency sneaks in.
4. **Optional GitHub Open-Source Discovery:** When standard primitives aren't enough, follow the strict 5-stage GitHub gate (`DISCOVER → EVALUATE → VERIFY → COMPARE → ADOPT OR REJECT`) in [github-oss-discovery.md](./references/github-oss-discovery.md).
5. **Refactor & Integrate:** Strip hardcoded demo colors/copy, wire into semantic CSS variables, preserve keyboard navigation/ARIA semantics, and confirm TypeScript types compile cleanly.

---
name: website-builder
description: >-
  Production frontend implementation skill for React, Next.js, TypeScript,
  Tailwind CSS, shadcn/ui, semantic HTML, responsive layout engineering,
  accessibility, and React performance optimization. Use when building new
  websites/apps or upgrading existing frontends without breaking existing
  architecture, routing, auth, or business logic.
---

# Website Builder

Implements clean, modular, accessible, production-ready frontend code aligned with `creative-designer`'s tokens and `component-scout`'s audited free primitives.

## Mandatory Pre-Edit Inspection

Before editing files or installing a single package:
1. Read `package.json`, `tsconfig.json`, and CSS/Tailwind entry files (`app/globals.css`, `tailwind.config.*`, `components.json`).
2. Map existing routing (Next.js App Router vs Pages Router vs React Router), auth guards/middleware, API hooks/clients, and state management.
3. **Preserve Existing Logic:** Never overwrite or break authentication, API endpoints, form submission handlers, validation schemas, or routing while upgrading UI.
4. **No Speculative Installs:** Only install a recommended free library (`motion`, `gsap`, `lucide-react`, `recharts`, `react-hook-form`, `zod`, `three`, `@react-three/fiber`, `lenis`) when the feature genuinely needs it and no equivalent already exists in `package.json`.

See [stack-and-architecture.md](./references/stack-and-architecture.md) for stack conventions and safe upgrade rules.

## Implementation Standards

### Architecture & Code Quality
- **Modular Structure:** Separate page-level composition (`sections/` or feature modules) from reusable UI primitives (`components/ui/`) and domain components (`components/`).
- **TypeScript Strictness:** Type props, variants, and data shapes explicitly. Avoid `any` and silent casts.
- **No Duplication:** Extract shared layout wrappers, section headers, and card variants rather than copy-pasting blocks.

### Semantic HTML & Accessibility (WCAG AA)
- Use proper landmarks (`<header>`, `<nav>`, `<main>`, `<section aria-labelledby="...">`, `<footer>`).
- Enforce a single `<h1>` per page and logical heading order (`h1 → h2 → h3`) without skipping levels for styling.
- Every interactive element must be keyboard-accessible (`<button>` for actions, `<a>`/`<Link>` for navigation, visible `:focus-visible` ring, `aria-label` on icon-only buttons).
- Associate every form input with a `<label>` and expose validation errors via `aria-invalid` and `aria-describedby`.
- Provide meaningful `alt` text on informative images and `alt=""` / `aria-hidden="true"` on decorative icons/shapes.

### Responsive & Performance Craft
- Build mobile-first (`390px`) up through `768px`, `1280px`, and `1440px+` without horizontal overflow (`overflow-x-hidden` is never an excuse for broken grid widths—fix the child widths).
- Use `next/image` (or explicit `width`/`height` + `aspect-ratio`) to prevent CLS; mark above-the-fold hero images `priority`, lazy-load below-the-fold media.
- Keep Server Components (`app/` router) as the default in Next.js; isolate `"use client"` leaves strictly to interactive/animated boundaries.
- Code-split heavy optional components (`recharts`, `three`/`@react-three/fiber`) with dynamic imports when not needed above the fold.

---
name: frontend-master
description: >-
  Central frontend intelligence and orchestration skill. Use at the start of any
  substantial frontend task (building a website, web app, landing page, admin
  dashboard, developer tool, portfolio, e-commerce storefront, or major UI
  redesign) to classify the project archetype, enforce ₹0 open-source
  constraints, select the visual/technical strategy, and coordinate
  creative-designer, component-scout, motion-engineer, website-builder, and
  visual-qa.
---

# Frontend Master

Central orchestrator for building distinctive, production-grade frontends at zero cost. Never apply a one-size-fits-all template across projects.

## Core Orchestration Workflow

### 1. Intake & Context Inspection
- **Project Audit (if existing repo):** Inspect `package.json`, framework/router structure, styling setup (`tailwind.config.*`, CSS variables), auth/state/API layers, and existing design tokens before proposing any changes or dependencies.
- **Requirements Analysis:** Identify core user goals, primary conversion or workflow actions, target audience, brand tone, content density, and device mix.
- **Constraint Gate:** Confirm ₹0 budget — zero paid MCP servers, paid APIs, paid component tiers, or subscriptions. Refer to [workflow-and-constraints.md](./references/workflow-and-constraints.md).

### 2. Project Archetype Classification
Classify the project into its primary archetype (or deliberate hybrid) using [project-archetypes.md](./references/project-archetypes.md):
- **A. Marketing Websites** — Brand storytelling, trust, multi-page conversion.
- **B. SaaS Applications** — Workspace clarity, low-friction workflows, data density, keyboard ergonomics.
- **C. Admin Dashboards** — High-signal telemetry, tables, filters, role-safe CRUD, scannability.
- **D. Developer Tools** — Technical authority, terminal/code clarity, docs-grade legibility, dark/high-contrast discipline.
- **E. Portfolio Websites** — Editorial voice, bespoke pacing, work-first framing, expressive motion.
- **F. E-commerce Websites** — Product imagery prominence, fast filtering, variant clarity, frictionless cart/checkout UX.
- **G. Interactive Storytelling Websites** — Narrative progression, scroll-driven reveals, curated spatial/canvas moments.
- **H. Landing Pages** — Single-goal clarity, sharp value proposition, proof, focused CTA cadence.

Do not reuse the same layout grammar, palette, or section cadence across different archetypes.

### 3. Scaled Delegation Plan
Choose the workflow depth based on task scope:

- **Substantial Frontend Build / Redesign:**
  1. `creative-designer` → Establish visual direction, typography, color tokens, spacing, and section rhythm *before* writing components.
  2. `component-scout` → Research free/OSS components and GitHub resources matching the visual direction; verify licenses and dependencies.
  3. `website-builder` → Architect and implement modular, accessible, responsive code within the project's real stack.
  4. `motion-engineer` → Add purposeful, `prefers-reduced-motion`-safe motion and micro-interactions.
  5. `visual-qa` → Run the app, inspect in a live browser across `1440px`, `1280px`, `768px`, and `390px`, and iterate until clean.

- **Small / Surgical UI Task:**
  Skip full redesigns. Read the target components and activate only the needed specialist skills (typically `website-builder` + `visual-qa`, or `motion-engineer` + `visual-qa`).

## Non-Negotiable Guardrails
- Never force a rewrite of working auth, routing, API clients, or business logic.
- Never install libraries speculatively; every package must justify its bundle cost and license.
- Never approve generic AI tropes (default purple-blue gradients, repetitive 3-card feature rows, gratuitous glassmorphism, unmotivated continuous animations).
- Never mark work complete without executing `visual-qa` (or explicitly reporting browser tool limitations if unavailable).

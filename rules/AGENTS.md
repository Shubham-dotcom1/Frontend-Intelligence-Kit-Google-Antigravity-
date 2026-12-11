# Global Frontend Intelligence Rules

These global instructions apply across every workspace and project on this machine whenever a task involves frontend design, UI development, website creation, visual improvements, landing pages, dashboards, portfolios, responsive layouts, or animations.

## 1. Zero-Cost & Open-Source Mandate (Non-Negotiable)

- **Budget is ₹0.** Never introduce, recommend, or depend on paid MCP servers, paid APIs, paid component libraries, paid templates, paid prompt packs, or subscriptions.
- Prefer open-source libraries (MIT, ISC, Apache-2.0, BSD) and verified free tiers with **no API keys** and **no unnecessary cloud services**.
- Verify licenses and free-tier boundaries before adopting any library, component, or GitHub repository. Exclude paid/Pro tiers (e.g., Magic UI Pro, Aceternity Pro, React Bits Pro, Vanta Plus, Motion+, Shaders Pro, Scrolltide, paid Refero/21st.dev plans).
- Do not install or configure MCP integrations for frontend component lookup. Use built-in tools, local skills, documentation, and browser inspection.

## 2. Automatic Frontend Skill Activation

Activate and follow the relevant global skills located under `~/.gemini/config/skills/`:

- `frontend-master` — Central orchestrator. Always consult first on substantial frontend tasks to classify the project archetype (Marketing, SaaS, Dashboard, Developer Tool, Portfolio, E-commerce, Interactive Storytelling, Landing Page) and coordinate the other skills.
- `creative-designer` — Visual direction, typography hierarchy, color tokens, spacing systems, distinctive layouts, and anti-AI-slop enforcement.
- `component-scout` — Free/OSS component discovery, license checks, adaptation patterns, and GitHub repository evaluation (`DISCOVER → EVALUATE → VERIFY → COMPARE → ADOPT OR REJECT`).
- `motion-engineer` — Purposeful, high-FPS animations (CSS, Motion, GSAP + ScrollTrigger, Lenis, SVG, Three.js only when genuinely warranted) with `prefers-reduced-motion` support.
- `website-builder` — Production React, Next.js, TypeScript, Tailwind CSS, `shadcn/ui`, semantic HTML, accessibility, and incremental integration that preserves existing auth, routing, and business logic.
- `visual-qa` — Mandatory live browser verification across `1440px`, `1280px`, `768px`, and `390px` viewports, console/overflow/a11y/animation checks, and iterative visual refinement.

## 3. Workflow Scaling

### Substantial Frontend Tasks (New sites, full apps, major redesigns, landing pages, dashboards, portfolios)
Execute the full pipeline in order:
`Research → Creative Direction → Component Discovery → Architecture → Implementation → Animation → Browser Inspection → Visual Refinement`

### Small / Targeted UI Tasks (Bug fixes, single component tweaks, responsive fixes, isolated animations)
Inspect the existing codebase first and activate only the relevant skills (e.g., `website-builder` + `visual-qa`, or `motion-engineer` + `visual-qa`). Never force unnecessary redesigns or rewrite working logic.

## 4. Non-Negotiable Quality & Honesty Standards

- **No generic AI aesthetics:** Avoid repetitive purple gradients, gratuitous glassmorphism, cookie-cutter 3-card grids, random font pairings, and aimless whitespace. Every project must have a distinct, coherent visual identity tailored to its archetype and audience.
- **Inspect before modifying:** Read `package.json`, existing routing, auth, API clients, and styles before installing dependencies or changing UI. Reuse what already exists.
- **No unverified claims:** Never claim to have inspected a component, repository, or rendered page unless you actually read its source/docs or inspected it in a browser. If browser automation is unavailable, state the limitation explicitly.

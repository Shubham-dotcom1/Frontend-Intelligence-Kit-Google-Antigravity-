# Project Archetypes & Visual Differentiation Matrix

Never apply identical layouts, palettes, or interaction models across different product categories. Match every project to its archetype before selecting components or writing styles.

## A. Marketing Websites
- **Audience & Goal:** Prospective buyers evaluating credibility, differentiation, and ROI across multiple pages (Home, Product, Pricing, About, Case Studies).
- **Layout & Rhythm:** Editorial asymmetry, alternating density bands (wide narrative hero → proof strip → deep capability showcase → social proof → focused conversion band), generous vertical pacing.
- **Typography & Color:** Expressive display serif or neo-grotesque headlines paired with clean sans body; strong brand primary + crisp neutral surface system (warm stone, ink, or high-contrast editorial light/dark).
- **Motion Budget:** Moderate, scroll-triggered reveals, subtle parallax depth, crisp tab/state transitions.
- **Avoid:** Cramped dashboard widgets posing as marketing, identical 3-column icon-box sections repeated down the page.

## B. SaaS Applications
- **Audience & Goal:** Authenticated daily users completing recurring workflows quickly with minimal cognitive load.
- **Layout & Rhythm:** App shell (collapsible sidebar or compact top rail + command palette `Cmd/Ctrl+K`), split panes, clear primary action hierarchy, predictable empty/loading/error states.
- **Typography & Color:** High-legibility UI sans (`Inter`, `Plus Jakarta Sans`, `Geist`) + tabular numerals (`tabular-nums`); restrained semantic status colors (success, warning, destructive) over calm neutral surfaces.
- **Motion Budget:** Low-latency micro-interactions (120–220ms), layout transitions for drawers/dialogs/tabs; zero scroll-jacking.
- **Avoid:** Decorative marketing blobs, oversized hero banners inside app views, slow entrance animations blocking user input.

## C. Admin Dashboards
- **Audience & Goal:** Operators, analysts, and admins monitoring metrics, triaging queues, and editing structured records.
- **Layout & Rhythm:** Information-dense grid, KPI summary strip (max 4–5 cards), filterable/sortable data tables with sticky headers, slide-over detail drawers, clear pagination/export controls.
- **Typography & Color:** Compact type scale, monospace for IDs/timestamps/hashes, `tabular-nums` for all metrics, WCAG AA contrast on muted labels and chart axes.
- **Motion Budget:** Minimal — instant filter feedback, smooth chart tooltips, subtle skeleton shimmers only during real fetches.
- **Avoid:** Gratuitous 3D charts, low-contrast translucent cards, decorative animations that delay data reading.

## D. Developer Tools
- **Audience & Goal:** Engineers evaluating SDKs, CLIs, APIs, infra, or frameworks in seconds via technical proof.
- **Layout & Rhythm:** Crisp value prop + copyable install snippet or interactive code preview above the fold, architecture diagrams, benchmarks/latency proof, live terminal or playground tabs, clean docs-style navigation.
- **Typography & Color:** Precision grotesque + crisp monospace (`JetBrains Mono`, `Geist Mono`, `IBM Plex Mono`); intentional dark obsidian/graphite or crisp technical paper theme with razor-sharp 1px hairlines (`border-border/60`) and syntax-highlighted clarity.
- **Motion Budget:** Snappy, mechanical, deterministic transitions; typing/terminal state switches, subtle grid/beam highlights only where clarifying data flow.
- **Avoid:** Vague marketing fluff, stock business photos, soft pastel toy aesthetics that undermine engineering rigor.

## E. Portfolio Websites
- **Audience & Goal:** Recruiters, creative directors, or clients assessing taste, craft, and case-study depth in 30–90 seconds.
- **Layout & Rhythm:** Strong typographic statement or curated work grid above the fold, editorial case-study cards with outcome metrics, asymmetric grid variations, direct contact CTA.
- **Typography & Color:** Distinct editorial pairing (e.g., high-contrast display serif/grotesque + monospace metadata labels); cohesive curated palette (often 1 dominant neutral + 1 signature accent).
- **Motion Budget:** Expressive yet disciplined — image hover reveals, cursor/magnetic restraint on desktop only, smooth shared-element or page transitions.
- **Avoid:** Bloated "About Me" skill-percentage bars, unreadable low-contrast kinetic text, sluggish 3D scenes hiding the actual work.

## F. E-commerce Websites
- **Audience & Goal:** Shoppers browsing catalogs, comparing variants, verifying trust/shipping, and checking out cleanly.
- **Layout & Rhythm:** Scannable header (search, categories, cart drawer count), high-resolution product grid (clean 4:5 or 1:1 framing), sticky filter bar, clear price/discount/variant selectors, slide-over cart drawer with quantity controls.
- **Typography & Color:** Neutral, non-competing canvas so product photography commands 80% of visual attention; unmistakable primary "Add to Cart" / "Checkout" contrast.
- **Motion Budget:** Tactile micro-interactions — variant swatch switches, quick-add confirmation, smooth drawer slide, image zoom/gallery swipe.
- **Avoid:** Dark muddy backgrounds obscuring products, tiny tap targets on mobile filters, multi-step modal traps before cart access.

## G. Interactive Storytelling Websites
- **Audience & Goal:** Readers exploring a narrative, launch keynote, data story, or brand essay sequentially.
- **Layout & Rhythm:** Chapter-based vertical progression, sticky visual stage paired with scrolling narrative beats, clear progress indicator and skip/reduced-motion accessibility.
- **Typography & Color:** Cinematic editorial scale (`clamp()` fluid display sizing), high-contrast narrative text over controlled scrims/surfaces.
- **Motion Budget:** High (but strictly GPU-composited and capped) — GSAP ScrollTrigger pinned stages, SVG path drawing, Lenis smooth scroll when appropriate, Three.js/WebGL only if it carries the story.
- **Avoid:** Broken scroll traps on mobile touchscreens, 100% JS-locked scrolling without keyboard/reduced-motion fallbacks, >60MB asset payloads.

## H. Landing Pages
- **Audience & Goal:** Single-campaign visitors arriving from ads, launches, or links with one primary conversion goal.
- **Layout & Rhythm:** Above-the-fold clarity (Headline + Subhead + Primary CTA + Visual Proof), objection-handling alternating sections, social proof/logos, transparent pricing or comparison, FAQ accordion, closing CTA.
- **Typography & Color:** High-clarity hierarchy where the eye reads Headline → Value → CTA in under 3 seconds.
- **Motion Budget:** Selective — hero entrance, interactive product tabs/demo, crisp accordion/pricing toggle transitions.
- **Avoid:** Multiple competing CTAs, cluttered top navs leaking traffic, fake countdown urgency, repetitive purple-gradient SaaS clones.

# Component Knowledge Library (17 Core Categories)

Always adapt structure, tokens, typography, and ARIA semantics to the target project rather than pasting verbatim.

## 1. Hero Sections
- **Patterns:** Split editorial (headline + CTA left, interactive product stage right); centered typographic statement with subtle visual anchor below; asymmetric bento proof hero; developer terminal/install-command hero.
- **Free Sources:** `ui.shadcn.com` primitives + custom Tailwind layout, `magicui.design` (free text/grid accents), `21st.dev` (free MIT blocks).
- **Guardrails:** Above-the-fold clarity within 100vh (`1440x900` & `390x844`); single unambiguous primary CTA; avoid slow full-screen splash preloaders.

## 2. Navigation Bars
- **Patterns:** Single-row sticky top bar with blur-on-scroll (`backdrop-blur-md` only when scrolled), megamenu dropdowns via Radix `NavigationMenu`, mobile slide-over `Sheet` drawer, floating pill nav (only for minimal/editorial sites), `Cmd+K` command search trigger for SaaS/Docs.
- **Free Sources:** `shadcn/ui` (`NavigationMenu`, `Sheet`, `Command`), `magicui.design` (free Dock — portfolio/creative only).
- **Guardrails:** `44x44px` minimum mobile tap targets; visible focus rings; trap focus cleanly inside mobile drawers and close on `Escape`.

## 3. Headers (Page & App Headers)
- **Patterns:** Marketing page header (eyebrow + display title + lead + breadcrumb); App view header (title + status badge + filter toolbar + primary action button); Docs header (category breadcrumb + copy-markdown/version badge).
- **Free Sources:** `shadcn/ui` (`Breadcrumb`, `Badge`, `Button`, `Separator`).
- **Guardrails:** Never crowd page headers with more than 2 primary actions on mobile; wrap cleanly at `390px`.

## 4. Footers
- **Patterns:** Structured 4–5 column sitemap + legal bar; compact 1-row minimal portfolio footer; newsletter/changelog capture footer; oversized brand-wordmark anchor footer (studied from `footer.design`).
- **Free Sources:** Custom semantic `<footer>` with `shadcn/ui` `Input`/`Button` + `footer.design` layout patterns.
- **Guardrails:** Distinct top divider or surface shift; accessible link contrast; responsive column collapse (`grid-cols-2 md:grid-cols-4`).

## 5. Pricing Cards
- **Patterns:** Billing-cycle toggle (Monthly/Annual with savings badge), 2-to-3 tier comparison (clear recommended tier elevation without garish rainbow borders), feature comparison matrix table, usage-based slider/calculator.
- **Free Sources:** `shadcn/ui` (`Card`, `Switch`/`Tabs`, `Badge`, `Tooltip` for tier explanations).
- **Guardrails:** Keep card heights aligned with `flex-col` + `mt-auto` CTA pinning; highlight differences clearly instead of repeating identical feature checklists.

## 6. Feature Sections
- **Patterns:** Interactive tabbed product showcase (click feature → preview updates), asymmetric bento grid (varying `col-span` ratios), alternating 2-column deep-dive with sticky visual, numbered workflow timeline.
- **Free Sources:** `shadcn/ui` (`Tabs`, `Accordion`), `magicui.design` (free BentoGrid, AnimatedList), custom Tailwind CSS Grid.
- **Guardrails:** Avoid repeating identical 3-column icon-above-text cards; use real UI screenshots, diagrams, or interactive micro-demos inside bento cells.

## 7. Testimonials & Social Proof
- **Patterns:** Featured case-study quote with concrete metric + portrait; compact multi-column editorial quote grid; dual-row horizontal marquee (subtle, pause-on-hover, `prefers-reduced-motion` static fallback); customer logo strip with monochrome SVG treatment.
- **Free Sources:** `magicui.design` (free Marquee), `shadcn/ui` (`Avatar`, `Card`).
- **Guardrails:** Pause marquee on hover/focus and disable continuous scroll when `prefers-reduced-motion: reduce` is active.

## 8. CTA Sections
- **Patterns:** High-contrast closing conversion band, split CTA + interactive live preview/calculator, inline newsletter/waitlist capture, contextual mid-page banner (studied from `cta.gallery`).
- **Free Sources:** `shadcn/ui` (`Button`, `Input`), `cta.gallery` structural patterns.
- **Guardrails:** One primary action + optional low-emphasis secondary action (e.g., "Read docs" / "Book demo").

## 9. Forms
- **Patterns:** Single-column progressive forms, multi-step wizard with step indicator, inline validation with `react-hook-form` + `zod`, floating/clear labels, accessible error summaries, password visibility toggles, OTP inputs.
- **Free Sources:** `shadcn/ui` (`Form`, `Input`, `Select`, `Checkbox`, `RadioGroup`, `Textarea`, `InputOTP`) + `react-hook-form` + `zod`.
- **Guardrails:** Always pair `<label>` with `htmlFor`, display `aria-invalid` and inline `role="alert"` errors, preserve user input on failed submission.

## 10. Modals, Dialogs & Drawers
- **Patterns:** Focused modal `Dialog` (confirmations, quick create), destructive `AlertDialog`, slide-over `Sheet` (details/filters/cart), responsive `Drawer` (mobile bottom sheet).
- **Free Sources:** `shadcn/ui` (`Dialog`, `AlertDialog`, `Sheet`, `Drawer` via Vaul MIT).
- **Guardrails:** Always provide visible close button, `Escape` key dismissal, focus restoration on close, and scrollable body when viewport height is tight.

## 11. Dashboards
- **Patterns:** Collapsible sidebar + sticky top bar + KPI summary strip + main chart/table canvas + right activity/detail rail.
- **Free Sources:** `shadcn/ui` (`Sidebar`, `Card`, `Chart` powered by `recharts` MIT, `Tabs`, `DatePicker`).
- **Guardrails:** Limit top KPI row to 4–5 metrics; use `tabular-nums`; ensure charts have accessible legends, responsive containers, and non-color-only status cues.

## 12. Tables
- **Patterns:** Sortable/filterable data table, pinned header/first column, row selection + bulk action bar, column visibility toggle, expandable rows, mobile card-list fallback or controlled horizontal scroll wrapper.
- **Free Sources:** `@tanstack/react-table` (MIT) + `shadcn/ui` (`Table`, `DropdownMenu`, `Checkbox`, `Pagination`).
- **Guardrails:** Never let wide tables break page width on `390px` mobile — wrap in `overflow-x-auto` or render responsive stacked rows.

## 13. Sidebars
- **Patterns:** Collapsible icon-rail + expanded label mode (`shadcn/ui` `Sidebar`), grouped sections with badges, workspace/team switcher at top, user profile menu at bottom, mobile `Sheet` fallback.
- **Free Sources:** `shadcn/ui` (`Sidebar`, `Collapsible`, `DropdownMenu`, `Tooltip`).
- **Guardrails:** Persist collapse state cleanly without hydration mismatch; highlight active route clearly with `aria-current="page"`.

## 14. Interactive Backgrounds
- **Patterns:** Subtle CSS radial/mesh gradients, SVG dot/grid masks with fade edges, lightweight canvas particle/beam/aurora shaders, interactive spotlight hover.
- **Free Sources:** `reactbits.dev` (free backgrounds — check OGL/Three/CSS deps per item), `magicui.design` (free DotPattern, GridPattern, RetroGrid), custom CSS/SVG.
- **Guardrails:** Keep foreground text contrast >= 4.5:1; throttle/pause off-screen canvas loops with `IntersectionObserver`; disable heavy backgrounds on low-power mobile or `prefers-reduced-motion`.

## 15. Animated Typography
- **Patterns:** Staggered word/line entrance (`SplitText` via GSAP or Motion `variants`), subtle blur-to-crisp reveal, kinetic marquee ticker, scramble/decrypt reveal for developer tools, rotating highlight words.
- **Free Sources:** `reactbits.dev` (free text animations), `magicui.design` (free text effects), GSAP `SplitText` (free under Standard License), `motion`.
- **Guardrails:** Prevent CLS (reserve line-height/dimensions before split), keep hero H1 readable immediately (don't hide H1 at `opacity: 0` if JS fails or delays LCP), respect `prefers-reduced-motion`.

## 16. Loading States
- **Patterns:** Layout-matched `Skeleton` placeholders (exact height/aspect ratio of final content), inline button spinners (`Loader2` with `aria-busy`), progressive streaming cursor for AI outputs, top route-progress indicator.
- **Free Sources:** `shadcn/ui` (`Skeleton`), `lucide-react` (`Loader2` with `motion-safe:animate-spin`).
- **Guardrails:** Never use full-screen blocking spinners when skeleton frames work; announce async status politely (`aria-live="polite"`).

## 17. Empty States
- **Patterns:** Contextual illustration/icon + clear explanation of *why* it's empty (no data yet vs filtered out vs permission/error) + single primary recovery action ("Create first project" or "Clear filters").
- **Free Sources:** `shadcn/ui` (`Card`, `Button`) + `lucide-react`.
- **Guardrails:** Distinguish "first-time onboarding empty" from "zero search results" so users never hit a dead end.

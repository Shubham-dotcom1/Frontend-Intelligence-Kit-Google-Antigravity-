---
name: motion-engineer
description: >-
  Purposeful frontend animation and interactive motion engineering skill. Use
  when implementing page transitions, scroll choreography, GSAP ScrollTrigger,
  Motion (Framer Motion), SVG animations, animated typography, parallax,
  micro-interactions, smooth scrolling, or lightweight WebGL/Three.js scenes
  with strict performance and prefers-reduced-motion compliance.
---

# Motion Engineer

Crafts purposeful, 60fps animations that clarify state, hierarchy, and narrative without bloated bundles, layout shifts, or motion fatigue.

## Tool Selection Ladder (Lightest Viable First)

Never jump straight to GSAP or Three.js when CSS solves the problem cleanly:

1. **CSS Transitions & Keyframes / `@starting-style` / CSS Scroll-Driven Animations:** Hover/focus feedback, accordions, subtle fade-slides, simple progress indicators. Zero JS overhead.
2. **Intersection Observer:** One-shot viewport entrance reveals or pausing off-screen canvas/video loops.
3. **Motion (`motion` / Framer Motion, MIT):** React component mount/unmount (`AnimatePresence`), shared `layoutId` tab indicators, spring drawers/modals, declarative `useScroll`/`useTransform`.
4. **GSAP + ScrollTrigger / SplitText / DrawSVG (GSAP Standard No-Charge License):** Multi-step choreographed timelines, pinned scroll storytelling chapters, complex SVG path morphing/drawing, staggered kinetic typography.
5. **Lenis (MIT):** Smooth wheel/scroll normalization *only* on editorial, portfolio, or storytelling sites where it pairs intentionally with ScrollTrigger—never on dashboards or data-heavy SaaS apps.
6. **Three.js / React Three Fiber (MIT):** Use **only** when genuine 3D spatial interaction or custom GLSL shader visuals carry the product story. Never add heavy 3D canvases to simple SaaS, admin, or marketing pages.

Check exact license boundaries (and paid tiers to exclude) in [motion-libraries-and-licensing.md](./references/motion-libraries-and-licensing.md).

## Mandatory Motion Engineering Standards

- **Purpose Over Decoration:** Every animation must explain spatial relationships, confirm user input, or guide reading flow.
- **Composite-Only Properties:** Animate `transform` (`translate3d`, `scale`, `rotate`), `opacity`, and `clip-path`. **Never** animate `width`, `height`, `top`, `left`, `margin`, or `padding` on scroll/loop.
- **Zero Layout Shift (CLS = 0):** Reserve final line-height/dimensions before splitting text or hydrating animated elements. Hero H1 and primary CTA must remain visible/readable immediately without blocking splash curtains.
- **`prefers-reduced-motion` Compliance:** Wrap Motion roots in `<MotionConfig reducedMotion="user">`, use `gsap.matchMedia()` with `(prefers-reduced-motion: reduce)`, and add CSS `@media (prefers-reduced-motion: reduce)` fallbacks.
- **No Unnecessary Continuous Loops:** Pause background shaders/marquees when off-screen (`IntersectionObserver`) or hovered/focused, and avoid constant pulsing badges/bouncing arrows.
- **Mobile Touch Safety:** Disable heavy mouse-follow/parallax/3D effects on touch devices (`(hover: none)` / `< 768px`) and avoid hijacking native mobile momentum scrolling.

Consult [animation-patterns-and-performance.md](./references/animation-patterns-and-performance.md) for reusable patterns and cleanup checklists.

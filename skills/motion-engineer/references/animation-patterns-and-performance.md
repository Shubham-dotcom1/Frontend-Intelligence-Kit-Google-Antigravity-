# Animation Patterns & Performance Checklist

## 1. Core Patterns

### Micro-Interactions (CSS / Motion)
- **Button Press & Hover:** `transition-transform duration-150 ease-out active:scale-[0.98]` — crisp tactile response without sluggishness.
- **Shared Tab / Nav Indicator:** Motion `layoutId="active-tab"` with crisp spring (`stiffness: 380, damping: 32`) inside `<MotionConfig reducedMotion="user">`.
- **Card / List Stagger:** Keep total stagger sequence under `400ms` (`staggerChildren: 0.05`, `duration: 0.35`), trigger `once: true`, `amount: 0.15`.

### GSAP + ScrollTrigger (React / Next.js Safe Cleanup)
Always scope GSAP animations in React using `useGSAP` (from `@gsap/react`, MIT) or `gsap.context()` inside `useEffect` with cleanup, and gate motion with `gsap.matchMedia()`:
```tsx
const mm = gsap.matchMedia();
mm.add("(prefers-reduced-motion: no-preference)", () => {
  // ScrollTrigger timelines here — automatically reverted on unmount or reduced motion
});
return () => mm.revert();
```

### Animated Typography
- Pre-reserve layout box (`min-height` or inline-block line wrappers) so `SplitText` never causes a vertical jump.
- Keep hero H1 visible at initial paint or animate subtle `y: 12 → 0` with `opacity` over `<= 450ms` so LCP is never penalized.

### SVG Line Draw & Morph
- Use `stroke-dasharray` + `stroke-dashoffset` (CSS or GSAP `DrawSVGPlugin`) for crisp architectural diagrams, signatures, and connector beams.
- Keep SVG node counts lean (`< 150` paths) so mobile CPU stays cool.

### Parallax & Scroll-Driven Storytelling
- Use GPU `transform: translate3d(0, y, 0)` only (`scrub: true` or `useScroll` + `useTransform`).
- On `< 768px` mobile, convert horizontal pinned carousels or deep parallax layers into clean vertical stacked steps unless touch scrolling is explicitly tested and smooth.

### Page & Route Transitions
- Prefer native CSS View Transitions API (`document.startViewTransition` where progressive) or lightweight `AnimatePresence` opacity/translate fades (`150–220ms`). Never block route navigation with >300ms exit animations.

## 2. Performance & Accessibility Checklist

- [ ] `<MotionConfig reducedMotion="user">` wraps app/animated subtree, or `gsap.matchMedia()` checks `(prefers-reduced-motion: no-preference)`.
- [ ] CSS `@media (prefers-reduced-motion: reduce)` disables keyframe loops and smooth scroll-behavior.
- [ ] Zero continuous animations running off-screen (`IntersectionObserver` pauses `requestAnimationFrame` loops).
- [ ] Only `transform`, `opacity`, `clip-path`, and `filter` (sparingly) are animated; zero layout-thrashing properties (`top/left/width/height`).
- [ ] Dynamic `import()` / `React.lazy` wraps heavy Three.js or optional shader canvases so initial JS payload remains fast.

# Motion Libraries, Reference Sites & License Guide

All choices obey the **₹0 budget mandate**. Paid tiers listed below are strictly excluded.

## 1. Approved Free Animation Packages

| Library | License & Cost | What's Free | Excluded Paid Tier / Restrictions |
| :--- | :--- | :--- | :--- |
| **`motion`** (`https://motion.dev/`) | **MIT License (₹0)** | Full core React/JS animation engine (`motion.*`, `AnimatePresence`, `layoutId`, `useScroll`, `useSpring`, `MotionConfig`). | Exclude **Motion+** (paid companion add-on). |
| **`gsap`** (`https://gsap.com/`) | **GSAP Standard "No Charge" License (₹0)** | Core GSAP + **ScrollTrigger**, **SplitText**, **ScrollSmoother**, **MorphSVG**, **DrawSVG**, **Flip** — all free for commercial websites, apps, and client work. | Prohibited only from building a competing no-code visual website builder competing directly with Webflow. Always register plugins cleanly and clean up via `gsap.context()`. |
| **`lenis`** (`darkroomengineering/lenis`) | **MIT License (₹0)** | Full smooth-scroll library and React wrapper (`lenis/react`). | None. Sync `lenis.on('scroll', ScrollTrigger.update)` when pairing with GSAP. |
| **`three` + `@react-three/fiber` + `@react-three/drei`** | **MIT License (₹0)** | Full WebGL/3D scene graph, React renderer, and helpers. | None. Tree-shake and lazy-load via `next/dynamic` (`ssr: false`) so simple pages pay 0KB. |

## 2. Reference Sites: Free vs Paid Boundaries

- **`https://www.reactbits.dev/`**: Core animated text, cards, and backgrounds are free (**MIT + Commons Clause**: free for commercial/personal sites; cannot resell as a competing component library). Inspect per-component dependencies (`gsap`, `motion`, `ogl`, `three`). **Exclude React Bits Pro.**
- **`https://scrollshaders.com/` (`shaders.com`)**: Rendering engine/CLI bindings are **MIT**, while pre-made **Shaders Pro** collections/exports require a paid subscription. Never use paid Pro shaders—author custom lightweight GLSL/CSS shaders or use MIT-licensed Three.js/React Bits backgrounds instead.
- **`https://www.scrolltide.co/`**: **Paid subscription library.** Do not use or recommend paid templates/prompts from Scrolltide; replicate scroll choreography natively with free **GSAP ScrollTrigger** + **Motion** + **Lenis**.

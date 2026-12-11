# Visual QA Verification Checklist & Viewport Matrix

## 1. Mandatory 4-Viewport Audit Matrix

| Viewport | Width × Typical Height | What to Verify Specifically |
| :--- | :--- | :--- |
| **Desktop** | `1440 × 900` | Above-the-fold hero composition, max-width container balance, multi-column grid symmetry, sidebar + main dashboard proportions, no awkwardly stretched lines (`> 75ch`). |
| **Laptop** | `1280 × 800` | Header nav items don't wrap onto 2 lines; hero CTA & primary visual remain visible above the fold; sticky elements don't collide with fixed header. |
| **Tablet** | `768 × 1024` | Grid transitions (`3/4 col → 2 col`), mobile/tablet nav drawer trigger appears cleanly if desktop links crowd, tables scroll horizontally cleanly inside wrappers, sidebar collapses to drawer. |
| **Mobile** | `390 × 844` | Zero horizontal overflow (`scrollWidth <= innerWidth`), >= `44×44px` tap targets, readable body text (`>= 15px`), stacked CTAs with clear gap, mobile drawers/modals fit inside viewport height. |

## 2. Browser Console & DOM Diagnostic Checks

When inspecting the live page in a browser or Playwright/DevTools session, verify:

1. **Zero Console Errors / Hydration Warnings:** No `Hydration failed`, `Text content does not match`, `404 (Not Found)` on fonts/images/scripts, or uncaught `TypeError`.
2. **Overflow Check:** Run `document.documentElement.scrollWidth > window.innerWidth` at `1440`, `1280`, `768`, and `390` — must be `false` at all four.
3. **Stuck Hidden Elements Check:** Scroll from top to bottom and verify no section remains stuck at `opacity: 0` due to a misfired `IntersectionObserver` or `ScrollTrigger`.
4. **Image & Font Load Check:** Every `<img>` has `complete && naturalWidth > 0`; `document.fonts.status === "loaded"`.
5. **Keyboard & Focus Check:** Press `Tab` through header, hero CTA, tabs, and modal triggers; confirm visible `:focus-visible` outline and `Escape` dismissal.

## 3. Issue Severity Triage

- **Blocker (Must Fix Before Done):** Broken routes/buttons, hydration crash, overlapping/clipped text, horizontal overflow on `390px` mobile, stuck `opacity: 0` content, broken auth/form submission.
- **Major (Must Fix Before Done):** Poor contrast (< 4.5:1), wrapped/crowded navbar on `1280px`, awkward tablet grid orphan cards, janky/layout-shifting animations, missing loading/empty states.
- **Minor (Polish Pass):** Micro-spacing tweaks, subtle hover refinement, icon alignment nudges.

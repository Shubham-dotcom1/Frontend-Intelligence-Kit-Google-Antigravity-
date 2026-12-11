# Production Stack & Safe Upgrade Reference

All recommended packages are **₹0 open-source** (`MIT` / `ISC` / GSAP Standard No-Charge License).

## 1. Core Stack Conventions

- **React & Next.js:** Prefer React Server Components for static/data sections and small `"use client"` leaf islands for interactive controls, forms, charts, and animations. Preserve existing middleware, route handlers, and Server Actions.
- **Tailwind CSS (v3 & v4):** Detect version in `package.json` before writing config (`@theme inline` in v4 vs `tailwind.config.ts` in v3). Map all visual tokens (`--background`, `--foreground`, `--primary`, `--muted`, `--border`, `--accent`) through CSS variables rather than hardcoding hex values inside components.
- **shadcn/ui (`ui.shadcn.com`, MIT):** Keep primitives cleanly in `components/ui/`. Extend via `cva` variants instead of duplicating components.

## 2. Approved Optional Packages (Install Only When Needed)

| Package | License | When to Use | When NOT to Install |
| :--- | :--- | :--- | :--- |
| `lucide-react` | ISC | Clean consistent iconography | Project already uses another icon pack (`@tabler/icons-react`, `heroicons`) |
| `react-hook-form` + `zod` | MIT | Multi-field forms, validation, wizards | Single 1-field newsletter/search input |
| `recharts` | MIT | SaaS/Admin dashboard charts (often via `shadcn/ui` Chart) | Marketing site with static metrics or 1 simple progress bar |
| `motion` | MIT | Declarative React transitions, drawers, `AnimatePresence`, `layoutId` | Simple hover/fade easily done in CSS |
| `gsap` (+ `@gsap/react`) | GSAP No-Charge | ScrollTrigger storytelling, SplitText, DrawSVG, complex timelines | Standard CRUD SaaS or admin dashboards |
| `lenis` | MIT | Editorial/portfolio smooth scroll paired with ScrollTrigger | Dashboards, docs, data tables |
| `three` + `@react-three/fiber` | MIT | Genuine 3D product viewer or interactive WebGL hero | Simple landing pages, SaaS, blogs, admin tools |

## 3. Incremental UI Upgrade Protocol (Existing Projects)

When improving an existing codebase:
1. **Audit First:** List existing routes, layout wrappers, auth providers (`SessionProvider`, Supabase/Clerk/Auth.js wrappers), and API hooks.
2. **Non-Destructive Token Upgrade:** Update theme variables and typography in the global stylesheet first so existing components benefit coherently.
3. **Preserve Props & Contracts:** Keep exported component names, props, form field names, and submit callbacks intact unless refactoring all callers safely.
4. **Verify Build & Types:** Run `npx tsc --noEmit` and production build (`npm run build` / `pnpm build`) after edits to catch type or SSR/hydration errors early.

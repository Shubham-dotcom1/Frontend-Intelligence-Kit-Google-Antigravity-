# GitHub Open-Source Intelligence & Repository Discovery

GitHub is an optional engineering knowledge source—never an excuse to bloat `package.json`. Follow this protocol strictly whenever evaluating open-source repositories.

## 1. Discovery Targets

Focus searches on high-signal areas:
- `https://github.com/trending`
- `https://github.com/topics/react`
- `https://github.com/topics/nextjs`
- `https://github.com/topics/tailwindcss`
- `https://github.com/topics/gsap`
- `https://github.com/topics/threejs`
- `https://github.com/topics/ui-components`

Target categories: accessible React primitives, Next.js starter patterns, dashboard/table utilities, WebGL/shader/GSAP examples, Tailwind design systems, a11y/perf tooling, and developer utilities.

## 2. Mandatory Decision Pipeline

**`DISCOVER → EVALUATE → VERIFY → COMPARE → ADOPT OR REJECT`**

Rule: *"Do not add components, packages, repositories, animations or dependencies just to make the project look more sophisticated. Every addition must justify its existence."*

### 10-Point Evaluation Checklist
Before adopting any repo or code snippet, check:
1. **Relevance:** Does it directly solve a real requirement in the current project?
2. **Public Source:** Is full source code openly readable (no obfuscated/binary payloads)?
3. **License Compatibility:** Inspect `LICENSE` (never assume public = free for commercial use). Prefer `MIT`, `ISC`, `Apache-2.0`, `BSD`. Flag `GPL`/`AGPL` or restrictive Commons Clause terms.
4. **Maintenance & Stability:** Check recent commits, releases, React/Next/Tailwind version compatibility.
5. **Open Critical Issues:** Check issue tracker/PRs for memory leaks, SSR hydration bugs, or security advisories.
6. **Dependency Compatibility:** Inspect `package.json` for peer dependency conflicts (e.g., React 18 vs 19, Tailwind v3 vs v4) or bloated transitive trees.
7. **Code Clarity:** Is the implementation clean, typed, and understandable enough to maintain locally?
8. **Security Hygiene:** No `postinstall` surprises, remote script loaders, eval patterns, or credential exposure.
9. **Net Value:** Does it demonstrably improve UX, accessibility, or visual craft?
10. **Simpler Alternative:** Can we build the exact needed piece in <80 lines of clean TypeScript/CSS without adding a dependency? If yes, reject the repo!

## 3. Safe Integration Rules

- **Inspect Existing Architecture First:** Never duplicate utilities already present in the project.
- **Cherry-Pick Over Full Cloning:** Extract or adapt only the needed component/pattern rather than importing an entire template repository.
- **Preserve Working Code:** Never force risky framework/dependency upgrades just to satisfy an external snippet.
- **Attribution & License Notices:** Retain required copyright/license headers when adapting MIT/ISC/Apache-2.0 code.
- **No Blind Scripts:** Never execute untrusted `curl | bash` or unknown CLI install scripts without inspecting what they install.

## 4. Archetype-Specific Judgment

- **SaaS / Admin Dashboards:** Prioritize data tables, accessible charts, virtualized lists, keyboard command palettes.
- **Portfolios / Storytelling:** Prioritize refined typography utilities, scroll choreography examples, clean image/shader helpers.
- **Developer Tools / AI Apps:** Prioritize streaming markdown renderers, syntax highlighters (`shiki`), terminal/code copy primitives, clean data visualization.
- **E-commerce:** Prioritize accessible carousels, variant pickers, filter state sync, fast image galleries.
- **Marketing / Landing Pages:** Prioritize lightweight conversion sections, interactive product demos, clean SVG/CSS polish.

If nothing worthwhile passes evaluation, adopt **nothing**. Quality and stability always outrank novelty.

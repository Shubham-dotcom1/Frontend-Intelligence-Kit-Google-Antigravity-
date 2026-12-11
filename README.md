# Frontend Intelligence Kit (Google Antigravity)

A zero-cost (`₹0`), open-source **Global Frontend Intelligence System** for Google Antigravity. It packages **6 specialized frontend skills** and a global orchestration rule (`AGENTS.md`) so Antigravity designs, builds, animates, and visually verifies production-grade websites without generic AI templates, paid MCP servers, or paid component subscriptions.

## Included Skills

| Skill | Purpose |
| :--- | :--- |
| `frontend-master` | Central orchestrator; classifies projects across 8 archetypes (Marketing, SaaS, Admin Dashboard, Dev Tool, Portfolio, E-commerce, Interactive Storytelling, Landing Page). |
| `creative-designer` | Pre-implementation visual direction, typography pairings, semantic OKLCH/HSL tokens, spacing systems, 13-category Design Inspiration Library, and anti-AI-slop rules. |
| `component-scout` | Free/OSS component discovery (`shadcn/ui`, `Magic UI` MIT, `React Bits` free core, `Aceternity` free, `21st.dev` free, `VantaUI` free), 17-category component library, and GitHub repo evaluation (`DISCOVER → EVALUATE → VERIFY → COMPARE → ADOPT OR REJECT`). |
| `motion-engineer` | Purposeful 60fps animations (`CSS`, `Motion` MIT, `GSAP` No-Charge License, `Lenis` MIT, `Three.js` MIT when warranted) with mandatory `prefers-reduced-motion` compliance. |
| `website-builder` | Modular React, Next.js, TypeScript, Tailwind CSS, `shadcn/ui` implementation that inspects existing code first and preserves auth, routing, and business logic. |
| `visual-qa` | Live browser verification across `1440px`, `1280px`, `768px`, and `390px` viewports, console/overflow/a11y checks, and iterative refinement. |

## Constraints

- **Budget:** ₹0 forever (no paid MCPs, no paid APIs, no Pro component tiers, no subscriptions).
- **No Paid Tiers:** Explicitly excludes Magic UI Pro, Aceternity Pro, React Bits Pro, Vanta Plus, Motion+, Shaders Pro, Scrolltide, and paid Refero/21st.dev plans.

---

## Installation for Friends

### Option A: One-Command Install (Recommended)

**Windows (PowerShell):**
```powershell
.\install.ps1
```

**macOS / Linux:**
```bash
chmod +x install.sh
./install.sh
```

What the installer does:
1. Copies all 6 skill folders into `~/.gemini/config/skills/` (`%USERPROFILE%\.gemini\config\skills\` on Windows).
2. Checks `~/.gemini/AGENTS.md`: if none exists, installs it; if you already have one, appends the Frontend Intelligence Rules cleanly without overwriting your existing rules.

### Option B: Install as a Native Antigravity Plugin (Zero Risk to Existing `AGENTS.md`)

Because this repository includes `plugin.json`, `rules/AGENTS.md`, and `skills/`, you can copy or clone the entire folder directly into your Antigravity plugins directory:

- **Global (all projects):**
  - Windows: `%USERPROFILE%\.gemini\config\plugins\frontend-intelligence-kit`
  - macOS/Linux: `~/.gemini/config/plugins/frontend-intelligence-kit`
- **Single Project Only:**
  - `<your-project>\.agents\plugins\frontend-intelligence-kit`

### Option C: Manual ZIP Install

1. Extract `frontend-intelligence-kit.zip`.
2. Copy the 6 folders from `skills/` into `~/.gemini/config/skills/`.
3. Copy (or append) `rules/AGENTS.md` into `~/.gemini/AGENTS.md`.
4. Restart Antigravity or start a new conversation.

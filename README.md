# model-tier-advisor (v2)

Dynamic 2D routing (**Model Tier × Thinking Level**: `Low` / `Medium` / `High` / `XHigh`) for AI coding agents with **zero hardcoded model names**. Auto-discovers your live available models and thinking levels at install and session start, keeping Frontier quota for hard problems and delegating lighter work down-tier.

## Quick Install

### macOS / Linux
```sh
curl -fsSL https://raw.githubusercontent.com/lZXGl/model-tier-advisor/main/install.sh | sh
```

### Windows (PowerShell)
```powershell
irm https://raw.githubusercontent.com/lZXGl/model-tier-advisor/main/install.ps1 | iex
```

Both installers auto-detect installed agent directories (`~/.gemini/config`, `~/.claude`, `~/.codex`, `~/.opencode`, `~/.agents`) and fall back to `~/.agents` if none exist.

### Manual Install

| Agent / Tool | Target Path |
|---|---|
| Gemini / Antigravity | `~/.gemini/config/skills/model-tier-advisor/SKILL.md` |
| Claude Code | `~/.claude/skills/model-tier-advisor/SKILL.md` |
| Codex CLI | `~/.codex/skills/model-tier-advisor/SKILL.md` |
| OpenCode | `~/.opencode/skills/model-tier-advisor/SKILL.md` |
| Generic / Multi-Agent | `~/.agents/skills/model-tier-advisor/SKILL.md` |
| Cursor / Windsurf | Copy `SKILL.md` into `.cursor/rules/model-tier-advisor.mdc` or `.windsurf/rules/model-tier-advisor.md` |

### First-Run Auto-Discovery Prompt

After installing, paste this once into your agent:

```text
Discover my live available models and thinking levels and configure model-tier-advisor
```

The agent scans your live runtime models, organizes them into the 6-slot matrix (`[🔴 XHigh]` down to `[🟢 Low]`) with **Primary** and **Sideways Failover** models, writes the local mapping to `.model-tier.json` / `AGENTS.md`, and shows you the table to confirm or tweak.

## 2D Routing Matrix (`Tier × Thinking Level`)

The advisor maps every task to the lowest `(Tier, Thinking Level)` pair discovered in your environment that can finish it reliably:

| Badge | Tier | Thinking | Best For |
|---|---|---|---|
| `[🔴 XHigh]` | Frontier | `XHigh` | Novel architecture, hard concurrency/math bugs, cross-repo refactors |
| `[🔴 High]` | Frontier | `High` | Complex multi-file builds, API/schema design, security reviews |
| `[🟡 High]` | Standard | `High` | Tricky single-module debugging, state logic, edge-case test suites |
| `[🟡 Medium]` | Standard | `Medium` | Routine features, UI components, targeted edits, unit tests |
| `[🟢 Medium]` | Fast / Utility | `Medium` | Small scripts, doc updates, log triage, config tweaks |
| `[🟢 Low]` | Fast / Utility | `Low` | File scans, grep sweeps, copies, formatting, quick lookups |

## Per-Project Thinking Profiles

Override default thinking depth per repository using one of three profiles:

- `lean`: Caps routine work at `Low`/`Medium` to maximize speed and preserve quota.
- `balanced` *(default)*: Matches thinking depth proportionally to task complexity.
- `deep`: Bumps architecture, debugging, and review tasks up one thinking level.

### `.model-tier.json`

```json
{
  "profile": "balanced",
  "tiers": {
    "🔴 XHigh": "<discovered-frontier-model (XHigh)>",
    "🔴 High": "<discovered-frontier-model (High)>",
    "🟡 High": "<discovered-standard-model (High)>",
    "🟡 Medium": "<discovered-standard-model (Medium)>",
    "🟢 Medium": "<discovered-fast-model (Medium)>",
    "🟢 Low": "<discovered-fast-model (Low)>"
  },
  "failover": {
    "🔴": "<discovered-alt-frontier-model (High)>",
    "🟡": "<discovered-alt-standard-model (Medium)>",
    "🟢": "<discovered-alt-fast-model (Low)>"
  }
}
```

### `AGENTS.md` / `CLAUDE.md` Snippet

```markdown
## Model Routing
Follow `model-tier-advisor` using the `balanced` profile.
Auto-discover live models and thinking levels before dispatching subagents or workers.
```

## Plan Mode (`/plan`) & Multi-Step Planning Routing

In `/plan` (or whenever planning a multi-step task), the advisor builds a routing table that assigns each part to a live-discovered `(Model + Thinking Level)` before execution starts—regardless of which model the main chat is currently using:

| Workstream | Route | Live Assignment | Scope |
|---|---|---|---|
| Backend & Schema | `[🔴 High]` | `<discovered-frontier-model> + High` | API endpoints, migrations, auth |
| Frontend & UI | `[🟡 Medium]` | `<discovered-standard-model> + Medium` | Components, layout, responsive styles |
| Research & Files | `[🟢 Low]` | `<discovered-fast-model> + Low` | Codebase scans, asset copies, log checks |

Right after finishing the plan, the agent presents this per-part routing breakdown in chat so you can swap any task's model or thinking level before approving. Once approved, subagents and swarm workers are dispatched using those exact live assignments (with your overrides) while the main session stays lean as the orchestrator.

## License

MIT

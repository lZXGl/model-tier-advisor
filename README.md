# model-tier-advisor

A universal, agent-agnostic `SKILL.md` for routing AI coding tasks across **Frontier (`[🔴]`)**, **Standard (`[🟡]`)**, and **Fast/Utility (`[🟢]`)** model tiers.

Works with **Claude Code**, **OpenAI Codex / ChatGPT**, **Cursor**, **Windsurf**, **Gemini CLI**, **OpenCode**, **Antigravity**, and any agent supporting the open `SKILL.md` convention.

## Why Use It?

* **Protects Frontier Quota:** Stops top-tier models from burning tokens on directory scans, log parsing, file copies, and boilerplate.
* **Cuts Context Bloat by 60–80%:** Enforces *Cheap Eyes First* (fast model finds `file:line` targets) and *Manifest-Only Returns* (subagents write to disk and reply with a 5–8 line summary).
* **Zero Vendor Lock-In:** Uses abstract capability tiers (`[🔴]` / `[🟡]` / `[🟢]`) instead of hardcoded model names, with clean adapters for every major agent platform.
* **Smart Escalation:** Starts cheap, escalates to `[🔴]` after 2 failed attempts, and rotates quota pools on rate limits.

## Quick Install

### One-Command Auto-Install
Auto-detects installed agent directories (`~/.claude`, `~/.codex`, `~/.opencode`, `~/.agents`):

```bash
curl -fsSL https://raw.githubusercontent.com/lZXGl/model-tier-advisor/main/install.sh | sh
```

Or install manually into a specific agent's skills directory:

| Agent | Install Command |
| :--- | :--- |
| **Claude Code** | `mkdir -p ~/.claude/skills/model-tier-advisor && cp SKILL.md ~/.claude/skills/model-tier-advisor/` |
| **Codex CLI** | `mkdir -p ~/.codex/skills/model-tier-advisor && cp SKILL.md ~/.codex/skills/model-tier-advisor/` |
| **OpenCode** | `mkdir -p ~/.opencode/skills/model-tier-advisor && cp SKILL.md ~/.opencode/skills/model-tier-advisor/` |
| **Antigravity / Generic `.agents`** | `mkdir -p ~/.agents/skills/model-tier-advisor && cp SKILL.md ~/.agents/skills/model-tier-advisor/` |
| **Cursor / Windsurf** | Copy `SKILL.md` into `.cursor/rules/model-tier-advisor.mdc` or reference it in your rules file |

Or clone directly:

```bash
git clone https://github.com/lZXGl/model-tier-advisor.git
```

## Tier Matrix (Antigravity / `agy`)

| Badge | Tier | Best For | `agy` `invoke_subagent` | `agy` `swarm` Models |
| :--- | :--- | :--- | :--- | :--- |
| **`[🔴]`** | Frontier | Architecture, DB/security, hard debugging, multi-system refactors | `inherit` (Neon Medium), `pro` | `gemini-4-neon-high`/`xhigh`, `gemini-4-carbon-high`, `claude-opus-5-5-high`/`medium`, `gemini-pro-orchestrator*` |
| **`[🟡]`** | Standard | Routine features, UI/API components, unit tests, parallel tracks | `flash` *(runtime alias)* | `gemini-4-hydrogen-medium`/`high`, `gemini-4-carbon-medium`, `claude-sonnet-5-5-medium`/`high` |
| **`[🟢]`** | Fast / Utility | Codebase sweeps, log analysis, doc lookups, file ops, test runs | `flash_lite` *(runtime alias)* | `gemini-4-hydrogen-low`, `claude-sonnet-5-5-low` |

> **Quota Pools in `agy`:** All Gemini 4 models (`neon`, `carbon`, `hydrogen`, `orchestrator*`) share one quota pool. **Claude 5.5** (`opus`, `sonnet`) uses a separate quota pool—rotate sideways to Claude 5.5 when Gemini quota is tight.

## Customizing Model IDs (`AGENTS.md`)

Pin exact `agy` model IDs in your `AGENTS.md` (or swap in Claude Code / Codex / Cursor IDs if using another agent):

```markdown
## Model Tier Overrides (agy)
- [🔴] Frontier: gemini-4-neon-high (fallback: claude-opus-5-5-high)
- [🟡] Standard: gemini-4-hydrogen-medium (fallback: claude-sonnet-5-5-medium)
- [🟢] Fast/Utility: gemini-4-hydrogen-low (fallback: claude-sonnet-5-5-low)
```

## License

MIT

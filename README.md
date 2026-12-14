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

## Tier Matrix (Universal — Works with Any Agent)

| Badge | Tier | Best For | Example Models (Any Agent) |
| :--- | :--- | :--- | :--- |
| **`[🔴]`** | Frontier | Architecture, DB/security, hard debugging, multi-system refactors | Claude Opus, o3 / GPT-5 (`high`), Gemini Pro / Neon / Carbon (`high`), DeepSeek-R1 |
| **`[🟡]`** | Standard | Routine features, UI/API components, unit tests, parallel tracks | Claude Sonnet, GPT-4.1 / GPT-5-mini, Gemini Hydrogen (`medium`/`high`), Qwen-Coder |
| **`[🟢]`** | Fast / Utility | Codebase sweeps, log analysis, doc lookups, file ops, test runs | Claude Haiku / Sonnet (`low`), GPT-4.1-mini/nano, Gemini Hydrogen (`low`), local small models |

### Antigravity (`agy`) Quick Mapping

| Badge | `invoke_subagent` | `swarm` Live Models | Quota Pool Note |
| :--- | :--- | :--- | :--- |
| **`[🔴]`** | `inherit`, `pro` | `gemini-4-neon-high`/`xhigh`, `gemini-4-carbon-high`, `claude-opus-5-5-high`/`medium`, `gemini-pro-orchestrator*` | Rotate to Claude 5.5 when Gemini quota is tight |
| **`[🟡]`** | `flash` *(alias)* | `gemini-4-hydrogen-medium`/`high`, `gemini-4-carbon-medium`, `claude-sonnet-5-5-medium`/`high` | Gemini 4 models share one pool; Claude 5.5 is separate |
| **`[🟢]`** | `flash_lite` *(alias)* | `gemini-4-hydrogen-low`, `claude-sonnet-5-5-low` | Use `low` effort instead of deprecated standalone Flash IDs |

## Customizing Model IDs

Pin exact model IDs for your own stack in `AGENTS.md`, `CLAUDE.md`, or `.cursorrules`:

```markdown
## Model Tier Overrides (Any Agent)
- [🔴] Frontier: <high-tier-model-id>   # e.g., claude-opus-5-5-high | gemini-4-neon-high | gpt-5
- [🟡] Standard: <mid-tier-model-id>    # e.g., claude-sonnet-5-5-medium | gemini-4-hydrogen-medium
- [🟢] Fast/Utility: <fast-model-id>    # e.g., claude-haiku | gemini-4-hydrogen-low | gpt-4.1-mini
```

## License

MIT

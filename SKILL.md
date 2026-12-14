---
name: model-tier-advisor
description: >-
  Universal, agent-agnostic model routing and quota-optimization skill. Maps tasks across Frontier ([🔴]), Standard ([🟡]), and Fast/Utility ([🟢]) tiers for any AI coding agent (Claude Code, Codex/ChatGPT, Cursor, Gemini CLI, OpenCode, Antigravity, etc.) to preserve high-tier quota, cut token usage, and speed up parallel work.
---

# Skill: model-tier-advisor

Routes every task to the cheapest model tier that can reliably complete it—protecting Frontier quota, shrinking context bloat, and speeding up multi-step builds on **any** AI agent platform.

## 1. The Three Capability Tiers

Never hardcode vendor codenames. At session start, map these three tiers to whatever models your current agent exposes:

| Badge | Tier | Role | Antigravity (`agy`) Mapping | Other Agents (Examples) |
| :--- | :--- | :--- | :--- | :--- |
| **`[🔴]`** | **Frontier / High** | Architecture, multi-system refactors, DB/security design, hard debugging (after 2+ failed tries) | Main `gemini-4-neon-medium` · `invoke_subagent`: `inherit`/`pro` · `swarm`: `gemini-4-neon-high`/`xhigh`, `gemini-4-carbon-high`, `claude-opus-5-5-high`/`medium` | Claude Opus, o3 / GPT-5 (high), DeepSeek-R1 |
| **`[🟡]`** | **Standard / Mid** | Routine features, UI/API components, unit tests, bounded refactoring, parallel tracks | `invoke_subagent`: `flash` *(alias)* · `swarm`: `gemini-4-hydrogen-medium`/`high`, `gemini-4-carbon-medium`, `claude-sonnet-5-5-medium`/`high` | Claude Sonnet, GPT-4.1 / GPT-5-mini, Qwen-Coder |
| **`[🟢]`** | **Fast / Utility** | Codebase scans, grep/file discovery, log parsing, doc lookups, file copies, test runs | `invoke_subagent`: `flash_lite` *(alias)* · `swarm`: `gemini-4-hydrogen-low`, `claude-sonnet-5-5-low` | Claude Haiku, GPT-4.1-mini/nano, local small models |

> **Antigravity (`agy`) Quota & Live Model Rule:** All Gemini 4 models (`neon`, `carbon`, `hydrogen`, `orchestrator*`) share one quota pool, while **Claude 5.5** (`opus`, `sonnet`) is a separate pool—rotate sideways to Claude 5.5 when Gemini quota is tight. Always verify exact `swarm` IDs via `swarm(action="models")` if unsure, and treat `flash`/`flash_lite` in `invoke_subagent` as runtime tier aliases. If an environment only exposes effort levels (`low` / `medium` / `high`), map `[🟢]` → `low`, `[🟡]` → `medium`, and `[🔴]` → `high`.

---

## 2. Platform Dispatch Adapters

Use whichever delegation mechanism your agent supports:

* **Claude Code**: `Agent` / `Task` tool with `model: "haiku"` (`[🟢]`), `"sonnet"` (`[🟡]`), or `"opus"` (`[🔴]`); use `Explore` subagent for `[🟢]` read-only scans.
* **Codex / ChatGPT Agents**: Delegate search/verification to smaller/fast models or low-reasoning workers; keep high-reasoning models for architecture and synthesis.
* **Cursor / Windsurf / Cline**: Switch model selector or background agents per phase (`[🟢]` for indexing/grep, `[🟡]` for implementation, `[🔴]` for design/hard bugs).
* **Antigravity (`agy`)**: Use `invoke_subagent` (`Model: 'flash_lite' | 'flash' | 'inherit' | 'pro'`) for single delegations, and `swarm(action="add", model="...")` with exact live IDs (`gemini-4-neon-*`, `gemini-4-carbon-*`, `gemini-4-hydrogen-*`, `claude-opus-5-5-*`, `claude-sonnet-5-5-*`) for multi-track `/plan` builds or quota-pool rotation.
* **Gemini CLI / OpenCode**: Route via subagent model tiers (`[🟢]` low/fast, `[🟡]` medium/standard, `[🔴]` high/pro).
* **No Subagents Available**: Still apply the **Triage**, **Cheap Eyes**, **Escalation**, and **Plan Tagging** rules below to tell the user when to switch models or reasoning effort.

---

## 3. Every-Turn Decision Tree

Evaluate each incoming request in order:

1. **Quick edit (<15s, single known file)** → Handle directly in the main session (skip delegation overhead).
2. **Search / directory sweep / log review / file copy / test run** → Offload to **`[🟢]`** immediately. Never burn Frontier tokens on grunt work.
3. **Routine feature / UI component / boilerplate / test suite** → Offload to **`[🟡]`** (especially when running multiple tracks in parallel).
4. **Architecture / complex debugging / cross-cutting refactor** → Run **`[🟢]` Cheap Eyes** first to pinpoint exact `file:line` targets, then execute with **`[🔴]`**.

---

## 4. Core Token-Saving Protocols

1. **Cheap Eyes First (`[🟢]` Before `[🔴]`):**
   * Before reading a large codebase on a Frontier model, dispatch a `[🟢]` read-only worker to locate exact file paths, symbol names, and line ranges.
   * The `[🔴]` model then reads only those targeted slices.
2. **Context-Budget Trigger:**
   * If a subtask requires reading **>5 files or >1,500 lines**, offload it to a fresh subagent (`[🟢]` for discovery, `[🟡]` for bounded edits) so the main conversation window stays lean.
3. **Parallel Fan-Out Threshold:**
   * When a task spans **3+ independent files, modules, or tracks**, automatically fan out parallel `[🟡]` workers (isolated workspaces if editing code) instead of running them sequentially.
4. **Write-to-Disk, Manifest-Only Return (Saves 60–80% Context):**
   * Worker subagents write files directly to disk and run verification commands in their own workspace.
   * Workers must **never** paste full file contents, large diffs, or raw logs back to the orchestrator.
   * Every worker returns a **5–8 line manifest**:
     * Action completed + tier badge (`[🔴]` / `[🟡]` / `[🟢]`)
     * Files created or modified (paths only)
     * Verification / test exit status
     * Blockers or open decisions (if any)
5. **Strict Anti-Waste Rule:**
   * Never use `[🔴]` to scan directories, read dozens of files, parse verbose CI logs, copy assets, or write repetitive boilerplate.
6. **Smart Escalation & Quota Fallback:**
   * **Escalate up**: If a `[🟢]` or `[🟡]` worker fails the same issue twice, stop retrying and escalate to `[🔴]` with the exact failure context.
   * **Rotate sideways**: If your primary `[🔴]` or `[🟡]` provider hits rate limits or quota, switch to an equivalent-tier model from a different quota pool rather than aborting.
7. **Post-Completion Summary:**
   * Report: what was done (with tier badge), files touched, and test/verification outcome.

---

## 5. Plan Mode Integration (`/plan`)

When writing an implementation plan:

1. Display the overall recommended orchestrator tier at the top (`[🔴]`, `[🟡]`, or `[🟢]`).
2. Tag every milestone or task with its optimal tier badge (e.g., `[🟢] Audit existing routes`, `[🔴] Design schema & auth`, `[🟡] Build UI & unit tests`).
3. During execution, dispatch independent `[🟡]` and `[🟢]` tasks in parallel while reserving `[🔴]` for sequential critical-path architecture.

---

## 6. Customizing for Your Setup

Add an optional local override block in your project's `AGENTS.md` / `CLAUDE.md` / `.cursorrules` to pin exact model IDs:

```markdown
## Model Tier Overrides
- [🔴] Frontier: <your-high-tier-model-id>
- [🟡] Standard: <your-mid-tier-model-id>
- [🟢] Fast/Utility: <your-fast-model-id>
```

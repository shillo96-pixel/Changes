# Phase 2 — Real Findings (supersedes fabricated earlier reports)

**Date:** 2026-04-17
**Status:** Replaces prior 02_duplicate_detection_report.md and 02_COMPLETION_REPORT.md fabricated numbers.

---

## Honest admission

The original Phase 2 reports invented numbers (12 duplicate sets, 45+ files). No actual byte-level comparison was performed. This document replaces them with real data from actual `ls` and `diff` of the file system.

---

## Real duplicate situation

### Locations found (verified via `find`)

| Path | Skills | Agents | Type |
|---|---|---|---|
| `~/.claude/` | 73 (gsd-*) | 31 (gsd-*) | **Global — authoritative** |
| `~/dev/system15-ui/.claude/` | 1 | 0 | Dev workspace (context-audit only) |
| `~/שלנו/.claude/` | 0 | 0 | Stub (`setting.local.json` typo) |
| `~/שלנו/מערכת מסחר מלאה/.claude/` | 0 | 0 | Stub (`settings.local.json`) |
| `~/שלנו/.../system15-claude-v2/.claude/` | 29 | 10 | Older trading variant |
| `~/שלנו/.../trading-claude-setup/.../.claude/` | 18 | 6 | Oldest trading variant |
| `~/שלנו/.../codex system/.../trading-dashboard-ui/.claude/` | **34** | **13** | **Canonical trading (newest superset)** |
| `~/שלנו/.../trading-dashboard-ui/.claude-backup-20260409/` | 0 | 0 | Empty backup |

### Key correction to Phase 2 premise

**Trading `.claude/` folders are NOT duplicates of the global `~/.claude/`.** They are domain-specific project configs (trading skills like `backtest-validator`, `broker-integration`, `live-trading-ops`, `position-sizing`). The global system has only `gsd-*` workflow skills. Zero overlap.

The real deduplication problem is **within the 3 trading variants**, not between trading and global.

---

## Diff results (trading variants → canonical)

Canonical chosen: `codex system/trading-dashboard/trading-dashboard-ui/.claude/`

### Skills unique to canonical (not in `system15-claude-v2`)
```
context-audit, incident-commander, mcp-builder,
skill-creator-anthropic, webapp-testing
```

### Skills unique to canonical (not in `trading-claude-setup`)
```
ai-delegate, auto-learn, context-audit, dashboard-integrator,
docker-research-runner, dual-track-enforcer, incident-commander,
installer-builder, mcp-builder, shared-insights, skill-creator-anthropic,
system-mapping-expert, system15-mapper, system15-splitter,
variant-optimizer, webapp-testing
```

### Agents unique to canonical
- vs `system15-claude-v2`: `code-reviewer`, `debugger`, `error-detective`
- vs `trading-claude-setup`: those + `codex-playwright-qa`, `multi-ai-orchestrator`, `system15-onboard`, `unify-research-paths`

**Conclusion:** Canonical is a strict superset. Safe to keep as the sole trading config. Others can be archived without data loss.

---

## Generic skills identified for global promotion

Verified via SKILL.md frontmatter inspection:

| Skill | Truly generic? | Reason |
|---|---|---|
| `skill-creator-anthropic` | ✅ | Skill creation framework (no trading mention) |
| `mcp-builder` | ✅ | MCP server dev guide |
| `incident-commander` | ✅ | SRE incident framework |
| `context-audit` | ✅ | Claude Code setup auditor |
| `webapp-testing` | ✅ | Playwright webapp testing |
| `token-budget` | ✅ | Token efficiency rules |
| `ai-delegate` | ✅ | Multi-AI routing (Gemini/Codex/Aider/Copilot/Ollama) |
| `memory-keeper` | ✅ | Cross-session decisions persistence |
| `shared-insights` | ✅ | Cross-session learnings layer |
| `auto-learn` | ✅ | Self-improvement loop reference |
| `code-refactor` | ❌ | Explicitly "refactor trading code" |
| `docker-research-runner` | ❌ | Runs `system15.py` Lean backtests |
| `dual-track-enforcer` | ❌ | Bybit execution rule |

10 promoted, 3 kept trading-scoped.

---

## Conflict resolution (applied)

1. **Canonical trading config:** `codex/.../trading-dashboard-ui/.claude/` — kept in place
2. **Older variants:** archived to `~/.claude/_archive_20260417/trading-variants/`
3. **Stubs:** archived to `~/.claude/_archive_20260417/stubs/`
4. **Empty backup:** archived (verified empty first)
5. **Global system:** untouched, 10 skills added

No data deleted. All archives preserved pending user review.

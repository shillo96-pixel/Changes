# Phase 1: System Discovery & File Mapping — Context

**Gathered:** 2026-04-17
**Status:** Ready for planning
**Source:** Phase 1 requirements from REQUIREMENTS.md

## Phase Boundary

This phase focuses exclusively on **discovery and inventory** of all Claude-related files across the entire system. The goal is to create a comprehensive, structured map of what exists where, how files are organized, and what categories they belong to.

This phase does NOT:
- Modify or move any files
- Analyze duplicates or conflicts (Phase 2)
- Recover missing tools (Phase 3)
- Make any consolidation decisions (Phase 4)

This phase DOES:
- Execute a complete filesystem scan targeting known Claude locations
- Discover additional Claude-related locations not initially known
- Categorize every discovered file by type and purpose
- Create a queryable inventory for downstream phases
- Identify all project-specific `.claude` directories

## Key Decisions

### Scope Definition
- **Includes:** All `.claude` directories, `.claude-plugin` files, memory files, skills, agents, commands, hooks, configurations (claude.md, CLAUDE.md, settings.json)
- **Excludes:** Third-party applications (Codex, VSCode itself), system-level Windows configurations, non-Claude files
- **Special Cases:** Backup files (e.g., `.claude-backup-*`) are discovered but flagged for Phase 2 analysis

### Search Strategy
1. **Known locations** — Systematically scan all provided paths
2. **Discovery scan** — Use filesystem patterns to find additional `.claude*` directories not in initial list
3. **Project scan** — Search user directories for project-specific Claude configurations

### File Categories
- **Configuration:** claude.md, CLAUDE.md, settings.json, config.json, .claudeignore, launch.json
- **Skills:** Skill files and definitions under skills/ directories
- **Agents:** Agent configurations and workflows under agents/
- **Memory:** Memory files (user profiles, feedback, project context, references)
- **Plugins:** Plugin definitions and configurations (.claude-plugin files)
- **Commands/Hooks:** Automation and hook definitions
- **Documentation:** README files, comments, specifications
- **Backups:** `.claude-backup-*` and archive files
- **GSD System:** get-shit-done workflow files (special category)

### Output Format
- CSV inventory with: Path | File/Folder | Type | Category | Size | Modified Date | Notes
- JSON structured index for programmatic access in later phases
- Categorized summary report with counts and distribution analysis

## Claude's Discretion

### Implementation Details (Not specified, up to planner)
- Exact scan order and prioritization (scan speed vs. thoroughness trade-off)
- Whether to use filesystem snapshots or live scanning
- Performance optimization for large directory trees
- How to handle symlinks and junction points
- Error handling strategy for inaccessible directories
- Whether to estimate or calculate exact file sizes
- Memory management for very large inventories

### Tools & Approach
- Which tools/languages to use for filesystem scanning
- Whether to create intermediate scan files or consolidate to final output
- How to ensure reproducibility of results
- Formatting preferences (CSV, JSON, markdown table, or hybrid)

---

**Phase Requirements Covered:**
- DIS-01: Complete System Scan
- DIS-02: Create Inventory Index
- DIS-03: Identify File Categories
- DIS-04: Track Location Duplicates

**Success Criteria:**
1. ✓ All Claude-related directories identified and documented
2. ✓ Complete inventory with structured metadata
3. ✓ Files categorized by type and purpose
4. ✓ Clear visibility into duplicate `.claude` folders

---

**Created:** 2026-04-17

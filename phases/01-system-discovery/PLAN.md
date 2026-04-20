# Phase 1: System Discovery & File Mapping — Execution Plan

**Phase Goal:** Create a comprehensive inventory of all Claude-related files across the entire system.

**Estimated Scope:** 4-6 hours (discovery + analysis + documentation)

**Success Criteria:**
1. All Claude-related directories on system identified and documented
2. Complete inventory with file paths, types, sizes, modification dates
3. Files categorized by type (config, skills, agents, memory, plugins, etc.)
4. Clear visibility into project-specific vs. global `.claude` folders

---

## Task Breakdown

### Task 1.1: Scan Known Locations (Priority: CRITICAL)
**Goal:** Execute systematic scan of all known Claude directories

**Inputs:**
- Known paths from user's initial list
- System locations (AppData, Program Files, VSCode extensions)

**Tasks:**
1. Create a master scan script (`scan_claude_system.ps1`) that:
   - Iterates through all provided known paths
   - Captures full file paths, sizes, modification dates
   - Detects and logs any inaccessible directories (permission errors)
   - Outputs results to temporary JSON format

2. Execute scan for each location category:
   - **User .claude directory:** `C:\Users\user\.claude` and all subdirectories
   - **Project-specific .claude:** `C:\Users\user\dev`, `C:\Users\user\שלנו`, other project roots
   - **VSCode extensions:** `C:\Users\user\.vscode\extensions\anthropic*`
   - **Windows AppData:** `C:\Users\user\AppData\Local\Packages\Claude*`, `C:\Users\user\AppData\Roaming\Claude*`
   - **CLI installations:** `C:\Users\user\AppData\Local\claude-cli-nodejs`
   - **Program Files:** `C:\Program Files\WindowsApps\Claude*`

3. Log all errors and inaccessible locations for review

**Acceptance Criteria:**
- ✓ Scan completes without critical failures
- ✓ All accessible directories traversed
- ✓ File count and location summary generated
- ✓ Inaccessible paths documented

**Deliverable:** `01_scan_known_locations.json`

---

### Task 1.2: Discovery Scan for Unknown Locations (Priority: HIGH)
**Goal:** Find additional Claude-related directories not in the initial known list

**Approach:**
1. Search for filesystem patterns indicating Claude config:
   - All directories named `.claude*` (including `.claude-plugin`, `.claude-backup-*`)
   - Files with name patterns: `claude.md`, `CLAUDE.md`, `claude.config.*`
   - Hidden directories starting with `.` that contain Claude-related files

2. Search in common user directories:
   - Home directory recursively (with depth limit to avoid full system scan)
   - Desktop, Documents, Downloads
   - Development directories (`C:\dev`, `C:\projects`, etc.)
   - Root user directory for any project-like folders

3. Pattern matching for Claude tool indicators:
   - Look for `gsd-*` (Get Shit Done workflow files)
   - Look for `skill-*` directories
   - Look for `agent-*.md` or similar agent definitions

**Tasks:**
1. Create discovery scan script (`discover_claude_locations.ps1`):
   - Uses recursive directory search with pattern matching
   - Limits search depth to prevent excessive system scanning
   - Excludes system directories and third-party apps
   - Validates found locations are Claude-related before including

2. Execute discovery against:
   - `C:\Users\user\` (user home, with depth limit of 6 levels)
   - `C:\Users\` (scan for other user profiles with Claude configs)
   - Any custom development directories user specifies

3. Cross-reference with known locations to identify new discoveries

**Acceptance Criteria:**
- ✓ Discovery scan completes in reasonable time
- ✓ All new Claude locations identified
- ✓ False positives filtered out
- ✓ New locations documented with discovery method

**Deliverable:** `02_discovery_scan.json` (new locations found)

---

### Task 1.3: Categorize and Classify Files (Priority: CRITICAL)
**Goal:** Organize discovered files into meaningful categories

**File Categories:**
```
CONFIGURATION:
  - claude.md, CLAUDE.md, settings.json, config.json
  - launch.json, keybindings.json, .claudeignore
  
SKILLS:
  - Files under /skills/ directories
  - Skill definitions and configurations
  
AGENTS:
  - Files under /agents/ directories
  - Agent workflows and definitions
  
MEMORY:
  - Files under /memory/ directories
  - User profiles, feedback, project context, references
  
PLUGINS:
  - .claude-plugin files and directories
  - Plugin ecosystem files
  
COMMANDS & HOOKS:
  - Command definitions
  - Hook implementations
  - Automation workflows
  
GSD SYSTEM:
  - get-shit-done workflow files
  - Phase directories
  - Planning artifacts (.planning/)
  
DOCUMENTATION:
  - README files
  - Documentation in .claude directories
  
BACKUPS & ARCHIVES:
  - .claude-backup-* files
  - Archive files
  - Old version files
  
CODEBASE:
  - Source code files
  - Build artifacts
  - Dependencies
```

**Tasks:**
1. Create categorization script (`categorize_files.ps1`) that:
   - Reads consolidated scan results
   - Applies classification rules based on filename, path, and location
   - Assigns each file to exactly one category
   - Handles ambiguous cases with notes
   - Tracks file statistics by category

2. Generate categorization report:
   - Count of files per category
   - Size totals per category
   - Location distribution (where each category is found)
   - Any ambiguous files that need manual review

3. Create detailed categorization taxonomy document

**Acceptance Criteria:**
- ✓ Every discovered file has a category
- ✓ Categorization rules are documented
- ✓ Ambiguous files flagged for review
- ✓ Category distribution analysis complete

**Deliverable:** `03_categorized_inventory.json` + `04_category_analysis.md`

---

### Task 1.4: Create Master Inventory Index (Priority: CRITICAL)
**Goal:** Build a comprehensive, queryable inventory document

**Format:** Structured index with both human-readable and machine-readable formats

**Index Should Include:**
```
Path | Type | Category | Size | Modified | Location_Type | Notes
(in CSV for Excel)
(+ JSON version for programmatic access)
```

**Location Types:**
- `global` — C:\Users\user\.claude and subdirectories
- `project-specific` — .claude in project directories
- `system` — Windows AppData, Program Files, VSCode extensions
- `backup` — Backup and archived files

**Tasks:**
1. Consolidate all scan results (1.1, 1.2, 1.3) into master dataset

2. Create CSV inventory:
   - One row per file/directory
   - Include all metadata: path, size, modified date, type, category, location
   - Sort by location, then by category, then by filename
   - Add summary statistics at top

3. Create JSON index:
   - Hierarchical structure for programmatic access
   - Indexed by location, category, and filename
   - Include metadata for each file
   - Enable filtering and searching in later phases

4. Create markdown summary report:
   - Total file count by category
   - Total size by category
   - Location distribution
   - Key findings and patterns

5. Generate duplicate location report:
   - Show all `.claude` directories found
   - Indicate which are global vs. project-specific
   - Flag potential conflicts

**Acceptance Criteria:**
- ✓ Master inventory in CSV format (Excel-compatible)
- ✓ Master inventory in JSON format (machine-readable)
- ✓ Markdown summary report with analysis
- ✓ Duplicate location report generated
- ✓ All discovered files included (no gaps)

**Deliverable:**
- `INVENTORY.csv` — Master inventory (human-readable)
- `INVENTORY.json` — Master inventory (machine-readable)
- `ANALYSIS_REPORT.md` — Summary analysis and findings

---

### Task 1.5: Identify Project-Specific Configurations (Priority: HIGH)
**Goal:** Clearly distinguish global system configuration from project-specific setups

**Tasks:**
1. Scan inventory for project-specific `.claude` directories:
   - List all `.claude` directories found outside of `C:\Users\user\.claude`
   - Identify the project each belongs to
   - Note any differences from global configuration
   - Flag for potential consolidation opportunities

2. Create project mapping:
   - Project Name | .claude Location | Configuration Type | Purpose
   - Identify which projects have custom skills, agents, or configuration

3. Identify redundancies:
   - Which `.claude` directories contain duplicate files from global location?
   - Which projects have overrides vs. extensions?
   - Which project configs could be simplified?

4. Generate consolidation opportunities report:
   - Flag projects that might benefit from using global skills
   - Identify projects with critical custom configuration
   - Note projects that need to keep separate setup

**Acceptance Criteria:**
- ✓ All project-specific configurations identified
- ✓ Project mapping complete
- ✓ Consolidation opportunities documented
- ✓ Report shows which projects must keep separate configs

**Deliverable:** `05_project_configurations.md` + `PROJECT_MAPPING.csv`

---

### Task 1.6: Generate Phase Completion Report (Priority: CRITICAL)
**Goal:** Document all phase outputs and success criteria verification

**Report Contents:**

```markdown
# Phase 1 Completion Report: System Discovery & File Mapping

## Executive Summary
- Total files discovered: [N]
- Total locations scanned: [N]
- New locations found: [N]
- Categories identified: [N]
- Total size of Claude ecosystem: [X GB]

## Discovery Results
### Known Locations Scanned
[List of all scanned locations with file counts]

### New Locations Discovered
[List of newly found locations with discovery method]

### File Categories Distribution
[Breakdown by category with counts and sizes]

## Key Findings
- [Finding 1: Important patterns observed]
- [Finding 2: Potential consolidation opportunities]
- [Finding 3: Any unusual configurations]
- [Finding 4: Dependencies or relationships]

## Deliverables Generated
- ✓ scan_results.json — Raw scan data
- ✓ INVENTORY.csv — Master inventory
- ✓ INVENTORY.json — Structured index
- ✓ category_analysis.md — Categorization details
- ✓ project_configurations.md — Project-specific setup
- ✓ duplicate_locations_report.md — Project .claude directories

## Success Criteria Verification
- [✓/✗] All Claude-related directories identified and documented
- [✓/✗] Complete inventory with structured metadata
- [✓/✗] Files categorized by type and purpose
- [✓/✗] Visibility into duplicate .claude folders

## Handoff to Phase 2
All inventory data ready for duplicate analysis in Phase 2.
Next: Run `/gsd-execute-phase 2` to begin deduplication analysis.

---
Completed: [DATE]
```

**Tasks:**
1. Verify all phase tasks completed successfully
2. Compile all outputs into consolidated report
3. Generate summary statistics
4. Document any discovered anomalies or concerns
5. Create checklist for Phase 2 handoff

**Acceptance Criteria:**
- ✓ Report summarizes all phase discoveries
- ✓ Success criteria verified
- ✓ All deliverables referenced
- ✓ Clear handoff to Phase 2

**Deliverable:** `01_COMPLETION_REPORT.md`

---

## Deliverables Summary

### Primary Outputs
1. **INVENTORY.csv** — Master inventory in CSV format
2. **INVENTORY.json** — Structured inventory in JSON
3. **ANALYSIS_REPORT.md** — Summary analysis with findings
4. **01_COMPLETION_REPORT.md** — Phase completion report

### Supporting Outputs
5. scan_results.json — Raw scan data from 1.1
6. discovery_scan.json — New locations from 1.2
7. categorized_inventory.json — Categorization results from 1.3
8. category_analysis.md — Category statistics
9. project_configurations.md — Project-specific config details
10. PROJECT_MAPPING.csv — Project to .claude directory mapping

### Review Artifacts (For Phase 2 Analysis)
- Duplicate location analysis
- Backup file inventory
- Conflicting configuration flags
- Project-specific override documentation

---

## Task Dependencies & Order

```
1.1 (Scan Known Locations)
    ↓
1.2 (Discovery Scan)
    ↓
1.3 (Categorize Files) ← requires 1.1 + 1.2
    ↓
1.4 (Create Master Inventory) ← requires 1.1, 1.2, 1.3
    ↓
1.5 (Project Configurations) ← requires 1.4
    ↓
1.6 (Completion Report) ← requires all above
```

**Critical path:** 1.1 → 1.2 → 1.3 → 1.4 → 1.6 (5 days minimum)
**Optional parallel:** 1.5 can run alongside 1.4

---

## Risk Mitigation

### Risk: Permissions Denied
**Mitigation:** 
- Log all inaccessible directories
- Document which areas couldn't be scanned
- Mark scan as incomplete if critical areas inaccessible
- Plan to run with elevated permissions if needed

### Risk: Excessive Scan Time
**Mitigation:**
- Implement depth limits on recursive searches
- Use patterns to narrow search scope
- Cache results to avoid re-scanning
- Monitor for timeout scenarios

### Risk: False Positives in Discovery
**Mitigation:**
- Validate discovered locations contain Claude-related files
- Manual review of ambiguous findings
- Cross-reference against known good locations
- Document verification process

### Risk: Incomplete Inventory
**Mitigation:**
- Verify scan completion before proceeding
- Generate file count summary
- Cross-check against known path counts
- Phase completion requires verified 100% coverage

---

## Success Metrics

**Phase Complete When:**
1. ✓ Scan of all known locations finished without critical failures
2. ✓ Discovery scan completed and new locations identified
3. ✓ 100% of discovered files categorized
4. ✓ Master inventory generated in CSV and JSON
5. ✓ Project-specific configurations documented
6. ✓ Completion report signed off
7. ✓ All deliverables present and verified

**Quality Gates:**
- All deliverables generated
- No gaps in inventory
- Categorization complete
- Project mapping accurate
- Ready for Phase 2 deduplication

---

**Created:** 2026-04-17
**Phase:** 1 (System Discovery & File Mapping)
**Milestone:** v1.0 Claude File System Consolidation

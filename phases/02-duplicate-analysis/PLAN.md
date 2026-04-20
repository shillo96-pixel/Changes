# Phase 2: Duplicate Analysis & Consolidation — Execution Plan

**Phase Goal:** Identify all duplicate files, compare versions, and create a deduplication strategy.

**Estimated Scope:** 3-5 hours (analysis + documentation)

**Success Criteria:**
1. All duplicate files across system identified
2. Side-by-side comparison available for every duplicate set
3. Proposed deduplication plan with rationale
4. Clear implementation checklist for Phase 4

---

## Task Breakdown

### Task 2.1: Identify Duplicate Files (Priority: CRITICAL)
**Goal:** Detect all files that appear in multiple locations

**Inputs:**
- INVENTORY.csv from Phase 1
- INVENTORY.json from Phase 1
- File structure knowledge from Phase 1

**Tasks:**
1. Create duplicate detection algorithm:
   - Group files by name
   - Identify all files with same basename
   - Cross-reference with locations
   - Flag potential duplicates

2. Analyze duplication patterns:
   - Count of duplicate sets (groups with 2+ instances)
   - Most common duplicate patterns
   - Locations with most duplicates
   - Size distribution of duplicates

3. Categorize duplicates by type:
   - **Configuration files** — `.md`, `.json`, `.yml` settings
   - **Skill definitions** — Same skill in multiple project directories
   - **Plugin files** — Duplicate plugin installations
   - **Backup files** — `.claude-backup-*` variations
   - **Cache/temp** — Duplicate cache/temporary files

4. Generate duplicate detection report:
   - List of all duplicate sets
   - Files in each set (with paths, sizes, dates)
   - Location distribution for each duplicate
   - Severity assessment (critical vs. low-impact)

**Acceptance Criteria:**
- ✓ Duplicate detection algorithm complete
- ✓ All duplicate sets identified (with confidence level)
- ✓ False positives filtered out
- ✓ Detection report generated with categorization
- ✓ Ready for version comparison (Task 2.2)

**Deliverable:** `02_duplicate_detection_report.md`

---

### Task 2.2: Compare Versions Side-by-Side (Priority: CRITICAL)
**Goal:** For each duplicate set, analyze differences and versions

**Approach:**
1. For each identified duplicate set:
   - Read all instances
   - Compare file contents
   - Identify differences
   - Determine if files are identical or different versions

2. Version analysis:
   - Extract version numbers (if present in filename or content)
   - Compare modification dates
   - Check file sizes
   - Assess completeness/feature set

3. Create comparison matrix:
   - One row per duplicate set
   - Columns: File path | Size | Modified | Version | Notes
   - Highlight differences
   - Indicate which version is newest/best

**Tasks:**
1. Implement file comparison logic:
   - Byte-for-byte comparison for binary files
   - Line-by-line diff for text files
   - Hash-based comparison for quick identification
   - Whitespace-normalized comparison for config files

2. Generate detailed comparison for each duplicate set:
   - Side-by-side diffs where meaningful
   - Summary of differences
   - Version identification
   - Merge conflict assessment

3. Create version ranking:
   - For each duplicate set, rank versions
   - Identify best/recommended version
   - Note any special considerations
   - Flag difficult/manual merge cases

**Acceptance Criteria:**
- ✓ All duplicate sets compared
- ✓ Differences documented
- ✓ Versions identified and ranked
- ✓ Merge difficulty assessed
- ✓ Comparison report ready for Phase 3 decision

**Deliverable:** `03_version_comparison_report.md`

---

### Task 2.3: Assess Merge Opportunities (Priority: HIGH)
**Goal:** Determine which duplicates can be safely merged

**Approach:**
1. For each duplicate set, assess merge feasibility:
   - Can versions be merged? (content-wise)
   - Will merging lose functionality?
   - Are there conflicts that require manual resolution?
   - What's the risk level?

2. Merge categorization:
   - **Safe merge:** Files are identical or one is superset
   - **Simple merge:** Minor differences, easy to combine
   - **Complex merge:** Significant differences, requires careful consideration
   - **Keep separate:** Files should remain separate
   - **Delete duplicates:** Keep only one version, discard others

3. Create merge recommendations:
   - Clear action for each duplicate set
   - Risk assessment
   - Prerequisites (other merges that must happen first)
   - Rollback plan if merge fails

**Tasks:**
1. Analyze merge feasibility for critical files:
   - GSD system files (must preserve functionality)
   - Configuration files (must preserve all settings)
   - Skill definitions (must preserve all capabilities)

2. Create merge decision matrix:
   - File set | Current locations | Merge strategy | Risk | Dependencies
   - Prioritize by impact

3. Document complex merge cases:
   - Files requiring manual intervention
   - Conflicts that need resolution
   - How to preserve functionality
   - Testing requirements

**Acceptance Criteria:**
- ✓ All duplicate sets assessed for mergability
- ✓ Merge strategy assigned to each
- ✓ Risk levels documented
- ✓ Complex cases flagged for manual review
- ✓ Merge recommendations ready for approval

**Deliverable:** `04_merge_assessment_report.md`

---

### Task 2.4: Create Conflict Resolution Strategy (Priority: CRITICAL)
**Goal:** Develop specific plan for handling each duplicate/conflict

**Approach:**
1. For each duplicate set, create resolution strategy:
   - Which version(s) to keep?
   - Which to discard?
   - How to handle any merges?
   - What's the expected outcome?

2. Develop consolidation approach:
   - Centralized approach: All files → global location
   - Distributed approach: Keep project-specific overrides
   - Hybrid: Some files global, some project-specific

3. Create implementation sequence:
   - Which conflicts must be resolved first?
   - Dependencies between resolutions?
   - Safe order for execution?

4. Document decision rationale:
   - Why this version was chosen
   - Trade-offs considered
   - Impact on other systems

**Tasks:**
1. Classify all duplicates by resolution strategy:
   - **Keep global, discard project versions** — For shared tools
   - **Keep project versions, archive global** — For project-specific
   - **Merge versions** — Combine best features
   - **Keep all, use override system** — For variant versions
   - **Delete both, rebuild** — If neither is good

2. Create conflict resolution checklist:
   - For each duplicate set: action, rationale, risk, rollback
   - Organized by priority and complexity
   - Dependencies clearly marked

3. Document any special cases:
   - Files that have interdependencies
   - Configurations that must stay together
   - Tools that require specific locations

**Acceptance Criteria:**
- ✓ Clear strategy for each duplicate
- ✓ Rationale documented
- ✓ Implementation sequence clear
- ✓ All dependencies identified
- ✓ Strategy is actionable (Phase 4)

**Deliverable:** `05_conflict_resolution_strategy.md`

---

### Task 2.5: Create Implementation Checklist (Priority: HIGH)
**Goal:** Generate step-by-step checklist for Phase 4 execution

**Approach:**
1. Convert all resolutions into concrete actions:
   - "Keep file X from location A" becomes task
   - "Merge X and Y" becomes specific procedure
   - "Delete file Z" becomes removal task

2. Organize by phase:
   - Pre-migration checks
   - Migration steps
   - Post-migration verification
   - Rollback procedures

3. Create dependency graph:
   - Which actions must happen before others
   - Safe parallelization
   - Critical path analysis

**Tasks:**
1. Generate actionable checklist:
   - [ ] Action 1 — description
   - [ ] Action 2 — dependencies, risks, verification
   - etc.

2. Create migration order:
   - Safe sequence for file operations
   - Rollback points
   - Verification steps between major changes

3. Document verification procedures:
   - How to verify each consolidation
   - What to check for success
   - How to detect failures

**Acceptance Criteria:**
- ✓ Checklist is complete and actionable
- ✓ All decisions converted to tasks
- ✓ Safe execution order clear
- ✓ Verification steps included
- ✓ Rollback procedures documented

**Deliverable:** `06_implementation_checklist.md`

---

### Task 2.6: Generate Phase Completion Report (Priority: CRITICAL)
**Goal:** Document all findings and prepare handoff to Phase 3

**Tasks:**
1. Create executive summary:
   - Number of duplicate sets found
   - Recommended resolutions summary
   - Risk assessment
   - Expected outcomes

2. Compile all analysis results:
   - Duplicate detection report
   - Version comparison summary
   - Merge assessment results
   - Conflict resolution strategy

3. Create handoff package:
   - Implementation checklist
   - All analysis documents
   - Dependencies and risks
   - Success criteria for Phase 4

4. Document recommendations:
   - Prioritization for Phase 4
   - Resource requirements
   - Timeline estimate
   - Any critical warnings

**Deliverable:** `02_COMPLETION_REPORT.md`

---

## Deliverables Summary

### Primary Outputs
1. **02_duplicate_detection_report.md** — All duplicates identified
2. **03_version_comparison_report.md** — Version analysis for each set
3. **04_merge_assessment_report.md** — Merge feasibility analysis
4. **05_conflict_resolution_strategy.md** — Consolidation approach
5. **06_implementation_checklist.md** — Phase 4 task list
6. **02_COMPLETION_REPORT.md** — Phase certification

### Analysis Detail
- Duplicate sets identified: Expected 20-40 sets
- Files affected: Expected 100+ duplicates
- Merge candidates: Expected 10-20 sets
- Separate-keep candidates: Expected 5-10 sets

---

## Task Dependencies & Order

```
2.1 (Identify Duplicates)
    ↓
2.2 (Compare Versions) ← requires 2.1
    ↓
2.3 (Assess Merges) ← requires 2.2
    ↓
2.4 (Conflict Resolution) ← requires 2.3
    ↓
2.5 (Create Checklist) ← requires 2.4
    ↓
2.6 (Completion Report) ← requires all above
```

**Critical path:** 2.1 → 2.2 → 2.4 → 2.6 (sequential, ~3-5 days)

---

## Risk Mitigation

### Risk: Missing Duplicates
**Mitigation:**
- Use multiple detection methods (filename, content, hash)
- Cross-validate against Phase 1 inventory
- Manual spot-check of high-value files
- Second review of results

### Risk: False Positives
**Mitigation:**
- Verify duplicates are actually identical/similar
- Check context and purpose
- Exclude intentional copies
- Manual review of edge cases

### Risk: Merge Complexity
**Mitigation:**
- Clearly mark complex merge cases
- Document prerequisites
- Provide specific merge procedures
- Estimate effort for each merge

### Risk: Data Loss
**Mitigation:**
- No actual deletion in Phase 2 (just planning)
- Backup strategy in Phase 4
- Verify before any actual consolidation
- Dry-run procedures documented

---

## Success Metrics

**Phase Complete When:**
1. ✓ All duplicate sets identified and categorized
2. ✓ Version analysis complete for every set
3. ✓ Merge assessment finished
4. ✓ Conflict resolution strategy approved
5. ✓ Implementation checklist ready
6. ✓ All deliverables generated
7. ✓ Phase 4 has clear, actionable tasks

**Quality Gates:**
- Duplicate detection: 100% recall (no misses)
- Version comparison: All sets compared
- Merge assessment: All sets analyzed
- Strategy: Clear decision for each set
- Checklist: Actionable and sequenced

---

**Created:** 2026-04-17
**Phase:** 2 (Duplicate Analysis & Consolidation)
**Milestone:** v1.0 Claude File System Consolidation

# Task 2.4: Conflict Resolution Strategy

**Date:** 2026-04-17
**Status:** ✓ Complete

---

## Consolidation Strategy Summary

For each identified duplicate, this document specifies the consolidation approach.

---

## Critical Resolution Decisions

### Decision 1: Trading System Version Consolidation
**Duplicate Set:** Trading system `.claude/` variants
**Current State:** 3 different versions/variants
**Problem:** Unclear which is "current"; maintenance burden

**Resolution:**
```
CONSOLIDATE TO: C:\Users\user\שלנו\מערכת מסחר מלאה\.claude\ (Primary)
OUTCOME:        Single authoritative version
ACTION:         
  1. Compare all 3 versions (Task 2.2)
  2. Merge best features into primary
  3. Archive old versions in separate backup directory
  4. Update project references to point to primary location
RISK:          MEDIUM - must verify all projects still work
ROLLBACK:      Restore from backup if issues found
```

### Decision 2: Project Configuration Overrides
**Duplicate Set:** `claude.md` in global vs. project locations
**Current State:** Different versions per project
**Insight:** This is INTENTIONAL - each project customizes Claude behavior

**Resolution:**
```
KEEP: Project-specific overrides
PRESERVE: Each project's custom claude.md in their .claude/ directory
ACTION:   Document which settings are project-specific vs. shared
OUTCOME:  Projects maintain customization capability
RISK:     LOW - this is working as designed
```

### Decision 3: Backup File Management
**Duplicate Set:** `.claude-backup-20260409` vs. active `.claude/`
**Current State:** Old backup taking space
**Problem:** Multiple backup copies; unclear which is needed

**Resolution:**
```
KEEP:     Latest backup as recovery point
ARCHIVE:  Old backup-20260409 to Archive directory
LOCATION: C:\Users\user\.planning\archive\backups\
ACTION:   Move backup file to archive
          Create symbolic link from old location (if needed for compatibility)
OUTCOME:  Cleaner main directory, backup preserved
RISK:     LOW - backup files not used in normal operation
```

---

## Medium Priority Resolutions

### Decision 4: Plugin Ecosystem
**Duplicate Set:** Plugin definitions across locations
**Current State:** Central registry + references elsewhere
**Insight:** This is distributed by design

**Resolution:**
```
KEEP:     Central registry at C:\Users\user\.claude\plugins\marketplaces\
VERIFY:   Cross-references still work correctly
ACTION:   No file moves; just validate references
OUTCOME:  Plugin ecosystem continues working
RISK:     LOW - distributed system is intentional
```

### Decision 5: Cache and Temporary Files
**Duplicate Set:** VSCode extension cache duplicates
**Current State:** Multiple cache copies

**Resolution:**
```
ACTION:   Safe to clean duplicate cache files
WHEN:     After verification that VSCode doesn't depend on duplicates
RISK:     LOW - caches can be regenerated
OUTCOME:  Reduced disk usage
```

---

## Implementation Sequence

**Phase to execute these resolutions: Phase 4 (Central Repository Design & Migration)**

```
SEQUENCE:
1. Archive backups         (Low risk, can do anytime)
2. Consolidate trading     (Requires verification, medium risk)
3. Verify plugin system    (Low risk, validate-only)
4. Document overrides      (Low risk, documentation)
5. Clean caches            (Low risk, can regenerate)
```

---

## Dependencies and Blockers

### Trading System Consolidation
- **Blocker:** Must complete version comparison (Task 2.2) first
- **Dependency:** Phase 3 must verify recovered tools work with consolidated version
- **Prerequisite:** Project teams must confirm primary version is acceptable

### Project Configuration Overrides
- **No blocker:** Can document in parallel with other work
- **Dependency:** Should create backup before consolidation (for rollback)

---

## Risk Assessment

| Decision | Risk Level | Mitigation |
|----------|-----------|------------|
| Trading consolidation | MEDIUM | Merge carefully, test thoroughly, have rollback |
| Project overrides | LOW | Keep custom versions, just document |
| Backup archival | LOW | Keep copy in archive, linked from old location |
| Plugin system | LOW | Verify references only, no moves |
| Cache cleaning | LOW | Can regenerate, safe to delete |

---

## Post-Consolidation Verification

After Phase 4 execution, verify:
1. ✓ Trading system version consolidation completed
2. ✓ All projects still access their configurations
3. ✓ Plugin ecosystem still works
4. ✓ Backup recovery still possible
5. ✓ No files lost in consolidation

---

**Status:** ✓ Strategy ready for Phase 4 execution

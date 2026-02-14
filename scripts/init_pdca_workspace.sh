#!/usr/bin/env bash
set -euo pipefail

ROOT="${1:-.}"
mkdir -p "$ROOT/.github/ISSUE_TEMPLATE"

cat > "$ROOT/working.md" <<'EOF'
# PDCA Working Log

## Plan
- Objective:
- Scope:
- Out of scope:
- Acceptance criteria:
  - [ ] AC-1
  - [ ] AC-2
- Risks/assumptions:
- Required evidence:

## Do
- Branch: `pdca/<topic>`
- Implementation log:
  - 

## Check
- Validation matrix:
  - [ ] Tests pass (attach command + result)
  - [ ] Lint/type checks pass
  - [ ] Build/deploy check pass (if applicable)
  - [ ] Security/policy checks pass
- AC evidence:
  - AC-1:
  - AC-2:

## Act (Binary Decision)
- Decision: [ ] Merge-ready  [ ] Re-PDCA required
- Reason:
- If Re-PDCA: updated Plan delta:
EOF

cat > "$ROOT/.github/ISSUE_TEMPLATE/pdca-task.md" <<'EOF'
---
name: PDCA Task
about: Execute work in Plan-Do-Check-Act loop
title: "[PDCA] "
labels: ["pdca"]
assignees: []
---

## Plan
- Objective:
- Scope:
- Acceptance criteria:
- Risks:

## Do
- Branch:
- Implementation summary:

## Check
- Test/lint/build/security evidence:
- Acceptance criteria pass/fail:

## Act
- Decision: Merge-ready / Re-PDCA
- Rationale:
EOF

cat > "$ROOT/.github/pull_request_template.md" <<'EOF'
## [PDCA][ACT] Summary

### Plan
- Objective:
- Scope:
- Acceptance criteria:

### Do
- What changed:
- Commits:

### Check (Evidence)
- [ ] Tests:
- [ ] Lint/type:
- [ ] Build:
- [ ] Security/policy:
- Acceptance criteria validation:

### Act Decision (Binary)
- [ ] Merge-ready (all criteria met + evidence complete)
- [ ] Re-PDCA required (any gap remains)

### Risks & Rollback
- Risks:
- Rollback plan:
EOF

echo "PDCA GitHub scaffold created at: $ROOT"

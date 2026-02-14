# PDCA Skills Read Pack


## File: skills/pdca-github/SKILL.md

---
name: pdca-github
description: Run PDCA (Plan-Do-Check-Act) delivery on GitHub with explicit release gates, branch discipline, and auditable artifacts. Use when a user asks to execute implementation work with planner/executor separation, create working.md-driven iteration, prepare issue/PR templates, enforce merge-or-reloop decisions, or package a reusable OpenClaw workflow for repositories.
---

# PDCA GitHub

## Overview

Use this skill to execute software work in a strict PDCA loop on GitHub: **Plan -> Do -> Check -> Act**. Keep outputs auditable, concise, and reusable across repos.

## Workflow

1. **Plan**
   - Create `working.md` with: objective, scope, acceptance criteria, risks, out-of-scope, and evidence needed.
   - Define branch name and expected deliverables before coding.

2. **Do**
   - Implement only what is inside plan scope.
   - Commit in small, meaningful chunks.
   - Keep a running evidence log in `working.md`.

3. **Check**
   - Validate acceptance criteria one-by-one with explicit pass/fail notes.
   - Run tests/lint/build/security checks relevant to the repo.
   - If evidence is incomplete, mark as failed.

4. **Act**
   - **Binary gate**:
     - goal met + evidence complete -> merge-ready
     - any gap -> mandatory re-PDCA (update plan and continue loop)

## GitHub Execution Rules

- Use branch naming: `pdca/<topic>`.
- Use issue title prefix: `[PDCA]`.
- Use PR title prefix: `[PDCA][ACT]`.
- Require PR body sections: Plan, Do, Check, Act Decision, Risks, Rollback.
- Never claim success without evidence in Check.

## Files to Generate

Use `scripts/init_pdca_workspace.sh` to scaffold:
- `working.md`
- `.github/ISSUE_TEMPLATE/pdca-task.md`
- `.github/pull_request_template.md`

Use `references/pdca-checklist.md` as the standard evaluation checklist.

## Output Contract

When reporting progress, always output:
1. Current PDCA phase
2. Completed evidence
3. Open gaps
4. Next action

Keep wording executive-clear and technical.



---


## File: skills/pdca-github/references/pdca-checklist.md

# PDCA Checklist (GitHub Delivery)

## Plan Gate
- Problem statement is clear and testable.
- Scope and out-of-scope are explicit.
- Acceptance criteria are measurable.
- Risks and assumptions are documented.
- Evidence requirements are defined before coding.

## Do Gate
- Work stays within scope.
- Commits are atomic and meaningful.
- Branch follows `pdca/<topic>`.
- `working.md` is updated continuously.

## Check Gate
- Functional checks pass.
- Non-functional checks pass where relevant (performance/reliability).
- Security/policy checks are executed and logged.
- Every acceptance criterion has evidence.
- Any failed/incomplete item is explicit.

## Act Gate (Binary)
- Merge only if all criteria pass and evidence is complete.
- If any gap exists, block merge and open re-PDCA loop.
- Record final decision and rationale in PR.

## Reporting Format
- Phase: Plan / Do / Check / Act
- Done: evidence completed
- Gaps: remaining blockers
- Next: immediate next step



---

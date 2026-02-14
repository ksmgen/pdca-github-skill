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

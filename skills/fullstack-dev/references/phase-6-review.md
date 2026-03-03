# Phase 6: Code Review

Perform a quality review of the code developed in this cycle.

## Trigger Condition

Phase 5 testing is complete.

## On‑demand Reads

| Trigger | File to read |
|---------|--------------|
| Always (review baseline) | `features/{feature-id}/design.md`, `code-standards.md` |
| API consistency check required | `common/conventions.md` |
| Involves modules with known debt | `knowledge/tech-debt.md` (check for new or resolved debt) |

## Steps

### Step 1: Define scope

Review all code changes related to the current requirement.

### Step 2: Review dimensions

1. **Correctness**: Is the logic correct? Are edge cases handled?
2. **Security**: Any injection, XSS, sensitive data leaks, etc.?
3. **Readability**: Are names clear? Are comments sufficient?
4. **Maintainability**: Are functions too long? Do they have single responsibility?
5. **Performance**: Any obvious performance issues (N+1 queries, unnecessary loops)?
6. **Consistency**: Does the code follow `code-standards.md`? For APIs, check `common/conventions.md`.
7. **Design compliance**: Does the implementation align with the design document?

### Step 3: Issue classification

- **Critical** (must fix): bugs, security vulnerabilities, data loss risks
- **Warning** (should fix): performance or readability issues
- **Info** (optional improvement): style or naming suggestions

### Step 4: Fixes and confirmation

1. Address all Critical issues
2. Evaluate and handle Warning issues
3. Log Info issues in tech-debt (if not fixed immediately)

### Step 5: Review report

Use `template-review.md` to create `features/{feature-id}/review.md`.

### Step 6: Knowledge capture

- New technical debt discovered → record in `knowledge/tech-debt.md`
- Standards issues found → update `code-standards.md` (if new rules are needed)

## Deliverables

- `features/{feature-id}/review.md` (new)
- `knowledge/tech-debt.md` (incremental append as needed)
- `code-standards.md` (incremental update as needed)

## Exit Criteria

- All Critical issues have been fixed
- Review report is produced
- task.md updated: phase-6 status `completed`, progress log appended

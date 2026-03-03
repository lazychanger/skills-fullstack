# Phase 7: Change Log

Record the changes made during this development cycle.

## Trigger Condition

Phase 6 code review is complete.

## On‑demand Reads

| Trigger | File to read |
|---------|--------------|
| Always (appending changes) | `{year}-changelog.md`, `{year}-plan-history.md` |
| Technical debt changes occurred | `knowledge/tech-debt.md` (update status of resolved items) |

## Steps

### Step 1: Changelog

Append incrementally to `{year}-changelog.md`.

Use the entry format defined in `template-changelog.md`, including:
- Date
- feature-id and requirement title
- Change type (feat / fix / refactor / docs, etc.)
- Summary of changes
- Modules involved
- Affected APIs (if any)
- Related database migrations (if any)

Append in reverse chronological order (latest at the top).

### Step 2: Plan History

Append incrementally to `{year}-plan-history.md`:
- feature-id
- requirement title
- priority (P0/P1/P2/P3)
- request date and completion date
- estimated vs actual duration
- status (completed)
- modules involved

### Step 3: Update Technical Debt Status

Review `knowledge/tech-debt.md`:
- Debt items resolved during this development → update status to "resolved", log resolution date and associated requirement
- Newly introduced but unresolved debt items → ensure they were recorded in Phase 3/6

## Deliverables

- `{year}-changelog.md` (incremental append)
- `{year}-plan-history.md` (incremental append)
- `knowledge/tech-debt.md` (status updates as needed)

### Step 4: Phase Commit

Generate a semantic commit and submit (user confirmation required):

- Format: `docs({feature-id}): {description}`
- Commit scope: requirement/design/testing/review docs + changelog + plan-history

## Exit Criteria

- Changelog entry appended
- Plan history updated (including priority and durations)
- Technical debt statuses synchronized
- Documents committed (after user confirmation)
- task.md updated: phase-7 status `completed`, progress log appended

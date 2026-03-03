# Phase 2: Requirement Analysis

Translate the user’s request into a structured requirement document.

## Trigger Condition

Completion of Phase 1 context loading.

## On‑demand Reads

This phase inherits the context loaded in Phase 1 and reads additional files as needed:

| Trigger | File to read |
|---------|--------------|
| Requirement contains business terms (check if already defined) | `knowledge/glossary.md` |
| Requirement is related to a historical requirement (iteration/extension) | `features/{related-id}/requirement.md` |

## Steps

### Step 1: Determine the feature-id and create the task document

Format: `YYYYMMDD-short-description` (e.g., `20260303-user-auth`).
Create directory: `features/{feature-id}/`

**Immediately create** `features/{feature-id}/task.md` (the first document to be created):
1. Populate YAML frontmatter using `template-task.md`
2. Set the todo entry for phase-2 to `in_progress`, others to `pending`
3. See SOP-1 in `sop-deliverables.md` for procedure

### Step 2: Draft the requirement document

Use the `template-requirement.md` to produce `features/{feature-id}/requirement.md`.

Core contents:
1. **Background**: why this feature is needed
2. **Goals**: what should be implemented
3. **Scope**: what is included and excluded
4. **Acceptance criteria**: how to determine completion
5. **Modules involved**: list based on Phase 1 impact analysis
6. **Estimated data changes**: whether DB/model changes are required
7. **Estimated API changes**: whether new/modified APIs are involved
8. **Risks and dependencies**: technical risks or external dependencies

### Step 3: Terminology synchronization

If the requirement introduces new business terms, incrementally update `knowledge/glossary.md` with:
- term name
- business definition
- suggested code entity mapping
- associated module

### Step 4: Priority and scheduling

Confirm priority and estimated duration with the user:
- Priority: P0 (urgent) / P1 (high) / P2 (medium) / P3 (low)
- Estimated duration: e.g. `3d`, `1w`
- Record in the requirement document; later sync to plan-history in Phase 7

### Step 5: Requirement confirmation

Present the requirement document to the user and confirm there are no omissions or deviations before proceeding.

## Deliverables

- `features/{feature-id}/task.md` (new, created first)
- `features/{feature-id}/requirement.md` (new)
- `knowledge/glossary.md` (incremental update if new terms)

## Exit Criteria

- task.md created, phase-2 status set to `completed`, progress log appended
- Requirement document created and confirmed by the user
- Acceptance criteria are clear and measurable
- Involved modules and scope of changes are explicit

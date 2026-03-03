# Phase 1: Context Loading

Run before starting any new requirement development. Load project context as needed and assess requirement impact.

## Trigger Condition

The user has提出 a new requirement or feature request.

## Core Principle: Read on Demand

**Do not load all references at once.** Files should be read conditionally to minimize context footprint.

## Steps

### Step 1: Must‑read – Project Index

Read `skills/<repo-name>/SKILL.md` to obtain:
- Project overview (tech stack, core capabilities)
- Module index table (module ID, name, responsibilities, whether it exposes APIs)

Use the module index plus the user’s description to preliminarily determine the **module scope** and **type of changes** involved, deciding which files to read next.

### Step 2: Conditional Reading – Trigger Matrix

| Trigger | File to read | Purpose |
|---------|--------------|---------|
| Involves an existing module | `modules/{module-id}.md` (only relevant modules) | Understand module responsibilities, dependencies, API summary |
| Involves ≥2 modules interacting | `dependency-graph.md` | Analyze upstream/downstream impact and detect cyclic dependency risks |
| Likely data changes | `data-model.md` | Understand entity relationships and evaluate schema impact |
| API additions/changes | `common/conventions.md` + `modules/{id}.openapi.yaml` | Follow common response norms and see existing endpoints |
| Requirement contains unclear business terms | `knowledge/glossary.md` | Verify term meaning and mapping to code entities |
| Involved module has known debt | `knowledge/tech-debt.md` | Evaluate if it can be cleared as part of the work |
| Architectural decisions involved | `knowledge/architecture-decisions.md` | Avoid conflicting with existing decisions |
| Third‑party services involved | `knowledge/external-integrations.md` | Reuse existing integration notes and gotchas |
| Environment/deployment changes | `knowledge/environments.md` | Check environment constraints and port availability |
| Performance/observability/logging/monitoring concern | `knowledge/observability.md` | Follow observability standards |
| Need to review deliverable process | `sop-deliverables.md` | Refer to SOP for the 5 core deliverables |
| Related to historical requirement | `features/{related-feature-id}/` | Learn prior design/implementation context |

**Decision basis:** match keywords in the user description and SKILL.md module index. When unsure, read module docs first (lightweight) then deepen as needed.

### Step 3: Impact Analysis

Using the context loaded in Step 2:

1. Identify modules affected and their upstream/downstream
2. Assess whether data models require changes
3. Determine if common components need modification (impacting other modules)
4. Identify need for new third‑party integrations
5. Flag technical debt that might be cleared (only if tech-debt.md was read)

### Step 4: Environment Confirmation (as needed)

Only when the requirement involves new dependencies, services, or deployment changes:
1. Read `knowledge/environments.md` (if not already in Step 2)
2. Verify that the development environment meets the conditions
3. Flag any new environment requirements early

### Step 5: Requirement Confirmation

Confirm with the user:
- Requirement boundaries and acceptance criteria
- Module scope involved (based on Step 3 analysis)
- Any time or technical constraints
- Whether partial refactoring is allowed
- Additional context needed for this iteration (the user may know of implicit dependencies)

## Exit Criteria

- Agent understands requirement and scope based on the loaded context
- Modules, data changes, and dependency scope are confirmed
- User agreement on requirement boundaries is reached
- All context needed for later phases has been loaded (no more, no less)

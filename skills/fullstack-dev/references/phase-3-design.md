# Phase 3: Technical Design

Based on requirement analysis, produce the technical design plan.

## Trigger Condition

Phase 2 requirement analysis is complete and confirmed by the user.

## On‑demand Reads

This phase loads additional context based on the analysis results (if not already loaded in Phase 1):

| Trigger | File to read |
|---------|--------------|
| Involves data changes | `data-model.md`, `db-migrations.md` |
| Involves module dependency changes | `dependency-graph.md` |
| Modifies existing module(s) | `modules/{module-id}.md` (only relevant modules) |
| Architectural decision needed | `knowledge/architecture-decisions.md` |
| Involves existing common conventions | `common/conventions.md` |
| Includes third‑party integration | `knowledge/external-integrations.md` |
| Module has known debt | `knowledge/tech-debt.md` |
| Performance/observability/logging/monitoring concern | `knowledge/observability.md` |

## Steps

### Step 1: Draft the design document

Use `template-design.md` to generate `features/{feature-id}/design.md`.

Core contents:
1. **Design overview**: high‑level summary
2. **Architecture**: module interactions (include Mermaid sequence/flow charts)
3. **Data model design**: entities and fields to add/modify
4. **API design**: interfaces to add/modify
5. **Key implementation strategies**: core algorithms, tech selections
6. **Refactoring plan** (if any): localized refactor of existing modules

### Step 2: Handle data changes

If data model changes are involved:
1. Incrementally update the Mermaid ER diagram in `data-model.md`—append new entities and update relationships in place
2. Append to `db-migrations.md`—include change date, associated requirement, migration SQL/plan, and rollback strategy

### Step 3: Update dependency graph

If module dependency changes occur:
1. Update the Mermaid graph in `dependency-graph.md`
2. Check for introduced cyclic dependencies and propose decoupling if present

### Step 4: Update module docs

Update `modules/{module-id}.md`:
- Add function descriptions
- Update dependency declarations
- Update API summaries

### Step 5: Record architecture decisions

If significant tech choices or architecture decisions are made, append to `knowledge/architecture-decisions.md`:
- Decision title + date
- Background and problem statement
- Alternatives considered (≥2)
- Final choice and rationale
- Linked requirement

### Step 6: Codify common patterns

If reusable common patterns are identified:
1. Update `common/conventions.md` (e.g., unified pagination params, list header responses, error codes)
2. Update `common/schemas.openapi.yaml` / `common/parameters.openapi.yaml`

### Step 7: Other knowledge updates

- Discover technical debt → append to `knowledge/tech-debt.md`
- Add new third‑party integration → append to `knowledge/external-integrations.md`

### Step 8: Design review

Present the design document to the user for confirmation.

## Deliverables

- `features/{feature-id}/design.md` (new)
- `data-model.md` (incremental update, as needed)
- `db-migrations.md` (incremental append, as needed)
- `dependency-graph.md` (incremental update, as needed)
- `modules/{module-id}.md` (incremental update)
- `knowledge/architecture-decisions.md` (incremental append, as needed)
- `knowledge/tech-debt.md` (incremental append, as needed)
- `knowledge/external-integrations.md` (incremental append, as needed)
- `common/conventions.md` (incremental update, as needed)
- `common/*.openapi.yaml` (incremental update, as needed)

## Exit Criteria

- Design document is complete and confirmed by the user
- All data changes reflected in the ER diagram and migration records
- Dependency graph is up to date
- Common patterns have been codified
- task.md updated: phase-3 status `completed`, progress log appended

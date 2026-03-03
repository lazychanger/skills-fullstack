# Phase 4: Coding Implementation

Write fully functional code based on the technical design.

## Trigger Condition

Phase 3 technical design is complete and confirmed by the user.

## On‑demand Reads

| Trigger | File to read |
|---------|--------------|
| Always (required for coding) | `features/{feature-id}/design.md` |
| Always (coding conventions) | `code-standards.md` |
| Involves API development | `common/conventions.md`, `modules/{id}.openapi.yaml` |
| Encounter similar historical issue | `knowledge/troubleshooting.md` (search by keywords) |
| Involves environment configuration | `knowledge/environments.md` |

## Steps

### Step 1: Code Implementation

Implement strictly according to the design document:

1. Create/modify code files following the module structure defined in the design
2. Follow the coding conventions in `code-standards.md`
3. When APIs are involved, adhere to common conventions in `common/conventions.md`

### Step 2: Comment Completeness

**Mandatory requirements**:
- All public functions/methods must have documentation comments (purpose, parameters, return values)
- All public types/structures must have documentation comments
- Complex business logic must include inline comments explaining intent
- Non-obvious algorithms or tricks must be commented with rationale

### Step 3: OpenAPI Synchronization

If interfaces change:
1. Update `modules/{module-id}.openapi.yaml`—paths and schemas
2. Update the main `openapi.yaml`—add new $ref entries (for new endpoints)
3. When adding a schema that references shared components, ensure the definition exists in `common/schemas.openapi.yaml`

### Step 4: Trouble Tracking

Record encountered issues and solutions in `knowledge/troubleshooting.md`:
- Problem symptoms
- Root cause analysis
- Solution
- Related module

### Step 5: Environment Changes

If development introduces new environment dependencies (new env vars, service ports, system packages, etc.), update `knowledge/environments.md`.

## Deliverables

- Fully runnable source code
- `modules/{module-id}.openapi.yaml` (incremental updates as needed)
- Main `openapi.yaml` (incremental updates as needed)
- `knowledge/troubleshooting.md` (incremental append as needed)
- `knowledge/environments.md` (incremental updates as needed)

### Step 6: Phase Commit

Generate a semantic commit and submit (user confirmation required):

- Format: `feat({module}): {description}` or `fix({module}): {description}`
- type inferred from requirement (feat/fix/refactor)
- scope is the primary module ID involved
- description generated from requirement title + change summary
- include feature code and OpenAPI files in the commit

## Exit Criteria

- Code builds/compiles successfully
- Comments cover all public interfaces and complex logic
- OpenAPI docs match actual interfaces
- Coding standards and design principles followed
- Code committed (after user confirmation)
- task.md updated: phase-4 status `completed`, progress log appended

# Phase 5: Testing

Write test code and produce a test report.

## Trigger Condition

Phase 4 coding implementation is complete.

## On‑demand Reads

| Trigger | File to read |
|---------|--------------|
| Always (test basis) | `features/{feature-id}/requirement.md`, `features/{feature-id}/design.md` |
| Involves API testing | `modules/{id}.openapi.yaml` + `common/conventions.md` (API contract and common conventions) |
| Encounter suspected historical issue | `knowledge/troubleshooting.md` (search by keywords) |

## Steps

### Step 1: Test Planning

Determine test scope based on requirement and design documents:
1. Unit tests: core business logic functions
2. Integration tests: module interactions, API end‑to‑end
3. Boundary conditions: null/edge/extreme values, invalid input

### Step 2: OpenAPI‑driven Test Generation

**Trigger:** API changes involved and `modules/{id}.openapi.yaml` exists.

Read the OpenAPI spec and automatically generate a skeleton of API test cases:

1. **For each changed endpoint**, generate cases for:
   - Happy path (200): valid params → expected response structure
   - Missing required parameters (400): remove each required field in turn
   - Authentication failure (401/403): no token / insufficient privileges
   - Resource not found (404): non-existent ID
   - Parameter boundary values: max/min string length, numeric bounds
2. **Validate paging/error code formats** using shared response structures in `common/conventions.md`
3. Mark generated cases with `// AUTO-GENERATED: review and supplement` as a starting point for manual additions in Step 3

### Step 3: Write Tests

1. Augment the auto‑generated skeleton with business logic tests
2. Write tests according to the project’s existing test framework and directory conventions
3. Keep test file names aligned with the files under test
4. Use clear naming reflecting test scenarios

### Step 4: Run Tests

1. Execute all tests
2. Record pass/fail results
3. Fix failing tests or related code

### Step 5: Test Report

Use `template-test-report.md` to create `features/{feature-id}/test-report.md`:
- Test scope and strategy
- Auto‑generated cases vs manually added cases
- List of test cases and results
- Coverage data (if available)
- Issues found and their resolution

### Step 6: Troubleshooting Log

Add any non-obvious problems discovered during testing to `knowledge/troubleshooting.md`.

## Deliverables

- Test code
- `features/{feature-id}/test-report.md` (new)
- `knowledge/troubleshooting.md` (incremental append as needed)

## Exit Criteria

- All tests pass
- Test report produced
- Core paths fully covered
- API tests cover all changed endpoints (if OpenAPI specification exists)
- task.md updated: phase-5 status `completed`, progress log appended

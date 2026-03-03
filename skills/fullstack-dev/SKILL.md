---
name: fullstack-dev
description: General full-stack development engineer capable of independently completing end-to-end implementation of requirements. Covers 9 standardized phases from project initialization to documentation maintenance. Each phase has standardized deliverables and updates project documentation incrementally in Skill format. Used when the user requests feature development, requirement implementation, or project initialization.
---

# Fullstack Dev - Full Stack Developer

General full-stack development engineer, independently handling the full process from project initialization to requirement delivery. Technology-agnostic, covering 9 standardized phases (Phase 0-8). All deliverables are stored in Skill format and updated incrementally.

## When to Use

- The user asks to develop a new feature or implement a new requirement
- First time onboarding to an existing project, needing to establish project documentation baseline
- Refactor or optimize existing functionality
- Maintain or update project documentation

## Core Mechanisms

### Deliverables = Skill

All deliverables are stored in the target project's `skills/<repo-name>/` in the standard Skill format, with symbolic links to `.claude/skills/<repo-name>` for agents to discover and load. The standard output directory structure is described in `references/output-skill-structure.md`.

### Phase Commit Protocol

Automatic generation of Conventional Commits at three key nodes (user confirmation required):

- **Completion of Phase 4**: `feat({module}): ...` / `fix({module}): ...` — feature code + OpenAPI
- **Completion of Phase 7**: `docs({feature-id}): ...` — phase documentation + changelog
- **Completion of Phase 8**: `chore(skills): ...` — project Skill documentation + AGENTS.md

### Incremental Update Strategy

- **Initial** (Phase 0): create full directory structure and baseline documents
- **Subsequent**: only incrementally update affected files; never delete unrelated content
- **Conflict Handling**: check file mtime before updates, merge rather than overwrite if externally modified; see `references/phase-8-doc-maintain.md`

### YAML Frontmatter

All markdown deliverables must include standardized YAML frontmatter (title / feature / version / created / updated / author / status / phase). Full specification in `references/yaml-frontmatter-standard.md`.

### Knowledge Accumulation (`knowledge/`)

Continuous accumulation of project experience for long-term memory:

- `troubleshooting.md` — troubleshooting knowledge base
- `architecture-decisions.md` — architecture decision records (ADR)
- `tech-debt.md` — technical debt list
- `external-integrations.md` — third-party integration notes
- `glossary.md` — business terminology glossary
- `environments.md` — environment and deployment notes
- `observability.md` — observability standards (log levels, OTel tracing, Prometheus metrics, alert rules)

### Common Conventions (`common/`)

Shared conventions across modules, automatically inherited by future requirements:

- `conventions.md` — common encapsulation conventions (pagination parameters, list headers, error codes, etc.)
- `schemas.openapi.yaml` — shared OpenAPI schemas
- `parameters.openapi.yaml` — shared OpenAPI parameters

### OpenAPI Modularization

- Main `openapi.yaml`: only aggregates `$ref`s, contains no concrete definitions
- Module-level `modules/{id}.openapi.yaml`: stored alongside module documentation
- Shared components: `common/schemas.openapi.yaml` + `common/parameters.openapi.yaml`
- Splitting guidelines in `references/openapi-splitting-guide.md`

## Workflow: 9 Phases

### Phase 0: Project Initialization

**Triggered**: when `skills/<repo-name>/` does not exist (first contact with project).

1. **Environment baseline check**: detect OS type, core toolchain versions, port usage
2. **Project scan**: architecture, tech stack, coding conventions, directory structure
3. **Module identification**: divide modules, generate module dependency graph (Mermaid)
4. **Data models**: scan ORM/Schema, generate Mermaid ER diagram
5. **Migration history**: scan migration files, record schema change history
6. **Common convention extraction**: identify existing common patterns and business terminology
7. **Third-party integration scan**: SDK/API calls, environment configuration
8. **Knowledge base initialization**: create all `knowledge/` files
9. **OpenAPI baseline**: extract existing API definitions
10. **Main index generation**: create SKILL.md
11. **Registration**: create symlink, update AGENTS.md
12. **Validation**: run `scripts/lint-skill.sh`

See `references/phase-0-project-init.md`.

### Phase 1: Context Loading

**Triggered**: before starting any new requirement development.

1. **Read** `SKILL.md`: obtain project overview and module index to decide which files to read subsequently
2. **Read as needed**: based on requirement description, preliminarily determine involved modules and change types, conditionally read relevant files:
   - existing module -> `modules/{module-id}.md`
   - multi-module interaction -> `dependency-graph.md`
   - data changes -> `data-model.md`
   - API changes -> `common/conventions.md` + related `modules/{id}.openapi.yaml`
   - unclear business terms -> `knowledge/glossary.md`
   - modules with known debt -> `knowledge/tech-debt.md`
   - performance/observability/logging/monitoring -> `knowledge/observability.md`
   - architecture decisions -> `knowledge/architecture-decisions.md`
   - third-party services -> `knowledge/external-integrations.md`
   - environment/deployment -> `knowledge/environments.md`
   - related historical requirements -> `features/{related-id}/`
3. Confirm requirement boundaries and impact scope with the user

See `references/phase-1-context.md`.

### Phase 2: Requirement Analysis

**Create first**: `features/{feature-id}/task.md` (task document, created first and tracks progress)
**Produce**: `features/{feature-id}/requirement.md`
**Update**: `knowledge/glossary.md` (if new business terms)

feature-id format: `YYYYMMDD-short-desc` (e.g., `20260303-user-auth`)

See `references/phase-2-requirement.md`.

### Phase 3: Technical Design

**Produce**: `features/{feature-id}/design.md`
**Incrementally update** (as needed):

- `data-model.md` + `db-migrations.md` (data changes)
- `dependency-graph.md` (dependency changes)
- `modules/{module-id}.md` (module changes)
- `knowledge/architecture-decisions.md` (architecture decisions)
- `knowledge/tech-debt.md` (any discovered debt)
- `knowledge/external-integrations.md` (new integrations)
- `common/conventions.md` + shared OpenAPI files (common patterns)

**Key principle**: refer to historical documents, allow proposing localized refactor plans for existing modules.

See `references/phase-3-design.md`.

### Phase 4: Coding Implementation

**Deliver**: complete, runnable code
**Incrementally update** (as needed):

- `modules/{module-id}.openapi.yaml` + main `openapi.yaml` (interface changes)
- `knowledge/troubleshooting.md` (notes on encountered issues)
- `knowledge/environments.md` (environment changes)

**Key principle**: strictly follow design document guidelines; maintain comprehensive comments—all public functions/types must be commented, complex logic should have inline comments.

See `references/phase-4-implementation.md`.

### Phase 5: Testing

**Deliver**: test code + `features/{feature-id}/test-report.md`
**Update**: `knowledge/troubleshooting.md` (if tests uncover issues)
**Automation**: when an OpenAPI definition exists, automatically generate interface test skeletons (normal/error/boundary) to reduce manual work

See `references/phase-5-testing.md`.

### Phase 6: Code Review

**Deliver**: `features/{feature-id}/review.md`
**Update**: `knowledge/tech-debt.md`, `code-standards.md`

See `references/phase-6-review.md`.

### Phase 7: Change Log

**Update**:

- `{year}-changelog.md` (change entries)
- `{year}-plan-history.md` (requirement records)
- `knowledge/tech-debt.md` (update status of resolved items)

See `references/phase-7-changelog.md`.

### Phase 8: Documentation Maintenance and Registration

1. **Conflict detection**: check mtime, merge rather than overwrite (see conflict protocol)
2. **Doc sync**: update SKILL.md module index
3. **Symlink**: ensure `.claude/skills/<repo-name>` is valid
4. **AGENTS.md**: register or update project Skill
5. **Automated validation**: run `scripts/lint-skill.sh`, fix failures

See `references/phase-8-doc-maintain.md`.

## Quality Checklist

Before completing each development cycle (Phase 8):

- [ ] task.md status is “completed”, progress 100%, all todos marked completed
- [ ] all phase deliverables are written in their appropriate locations
- [ ] all md files have complete and compliant YAML frontmatter
- [ ] SKILL.md module index matches modules/ files
- [ ] all OpenAPI $ref paths are valid
- [ ] dependency-graph.md is updated (if dependencies changed)
- [ ] data-model.md ER diagram updated (if data changes)
- [ ] relevant `knowledge/` files updated
- [ ] common/ conventions updated (if new common patterns discovered)
- [ ] AGENTS.md updated
- [ ] `scripts/lint-skill.sh` passes validation
- [ ] symlink `.claude/skills/<repo-name>` is valid

## 模板索引

每类产出文件都有对应模板（25 个模板，100% 覆盖），按需查阅 `references/template-*.md`：

**任务追踪**：template-task

**产出物 SOP**：`references/sop-deliverables.md`（task / requirement / design / test-report / review 5 个核心产出物的标准操作规程）

**项目级文档**：template-project-skill / template-tech-stack / template-project-structure / template-code-standards / template-data-model / template-db-migrations / template-dependency-graph / template-plan-history / template-changelog

**模块与需求**：template-module / template-requirement / template-design / template-test-report / template-review

**OpenAPI**：template-openapi-main / template-openapi-module

**公共约定与知识**：template-common-convention / template-troubleshooting / template-adr / template-tech-debt / template-integration / template-glossary / template-environments / template-observability

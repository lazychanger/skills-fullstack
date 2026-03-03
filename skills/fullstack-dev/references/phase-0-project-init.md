# Phase 0: Project Initialization

Executed when first onboarding to an existing repository; establishes the project documentation baseline.

## Trigger Condition

The `skills/<repo-name>/` directory does not exist.

## Steps

### Step 1: Environment Baseline Check (Runtime Context)

Before scanning the project, detect and record the current runtime environment:

1. **Operating System**: run `uname -s` and `uname -m` to identify OS type and architecture
2. **Language runtimes**: inspect versions of languages used by the project (e.g. `go version`, `node -v`, `python3 --version`)
3. **Package managers**: detect versions (npm/yarn/pnpm/go mod, etc.)
4. **Container tools**: `docker --version`, `docker-compose --version` (if present)
5. **Database clients**: check available CLI tools for databases
6. **Port usage**: run `ss -tlnp` or `lsof -i` to scan for key ports

Record results under the Runtime section of `tech-stack.md`.

### Step 2: Project Architecture Scan

1. Scan the repository root to identify entry points (main.go, index.ts, app.py, etc.)
2. Analyze directory structure layering (e.g. MVC, DDD, Clean Architecture)
3. Inspect build/config files (Makefile, Dockerfile, CI configs)
4. Generate `project-structure.md`.

### Step 3: Tech Stack Identification

1. Parse dependency declaration files (go.mod, package.json, requirements.txt, composer.json)
2. Record frameworks, core libraries, and versions
3. Identify database type (from ORM config or connection strings)
4. Produce `tech-stack.md`.

### Step 4: Coding Standards Extraction

1. Examine lint/config files (.eslintrc, .golangci.yml, .editorconfig, etc.)
2. Infer naming conventions and directory norms from existing code
3. Generate `code-standards.md`.

### Step 5: Module Identification & Dependency Map

1. Identify business modules based on framework patterns (route groups, controller directories, Proto services, etc.)
2. Analyze call relationships between modules (imports, RPC, events)
3. Create `modules/{module-id}.md` for each module
4. Generate `dependency-graph.md` (Mermaid graph format)

### Step 6: Data Models & Migrations

1. Scan ORM schema or database model definition files
2. Produce a Mermaid ER diagram
3. Scan migration directories and record schema change history
4. Produce `data-model.md` and `db-migrations.md`.

### Step 7: Common Conventions & Knowledge Base

1. Identify existing common patterns (response structure, error codes, pagination parameters, etc.) → `common/conventions.md`
2. Extract business terminology → `knowledge/glossary.md`
3. Scan for third‑party SDK/API usage → `knowledge/external-integrations.md`
4. Extract environment configuration data (.env, docker-compose, k8s manifests) → `knowledge/environments.md`
5. Pull architecture decisions from comments/READMEs → `knowledge/architecture-decisions.md`
6. Scan observability configurations (log libraries, OTel SDK, Prometheus exporters) → `knowledge/observability.md`
7. Initialize empty lists → `knowledge/tech-debt.md` and `knowledge/troubleshooting.md`

### Step 8: OpenAPI Baseline

1. If the project defines HTTP APIs, extract an initial OpenAPI specification
2. Create the main `openapi.yaml` (aggregation of $refs)
3. Create module-level `modules/{module-id}.openapi.yaml`
4. If shared components exist, create `common/schemas.openapi.yaml` and `common/parameters.openapi.yaml`

### Step 9: Generate Main Index & Register

1. Create `SKILL.md` – project overview and module index table
2. Create yearly files: `{year}-changelog.md`, `{year}-plan-history.md`
3. Establish a symlink: `ln -s ../../skills/<repo-name> .claude/skills/<repo-name>`
4. Update `AGENTS.md` to register the project Skill

### Step 10: Validation

Run `scripts/lint-skill.sh` to ensure outputs are complete and compliant.

## Exit Criteria

- `skills/<repo-name>/` created with all files having valid YAML frontmatter
- Symlink exists and is functional
- AGENTS.md entry is registered
- lint checks pass

# Tech Stack Document Template

**Frontmatter**: follow `yaml-frontmatter-standard.md`, with `phase: "project-init"` and `title: "Tech Stack"`.

## Body Structure

```markdown
# Tech Stack

## Core Technologies

| Category | Technology | Version | Notes |
|----------|------------|---------|-------|
| Language | {language} | {version} | |
| Framework | {framework} | {version} | |
| Database | {database} | {version} | |
| Cache | {cache} | {version} | |
| Message Queue | {mq} | {version} | |

## Core Dependencies

| Package | Version | Purpose |
|---------|---------|---------|
| {package} | {version} | {purpose} |

## Build Tools

| Tool | Version | Purpose |
|------|---------|---------|
| {tool} | {version} | {purpose} |

## Runtime Environment Baseline

> Automatically populated during Phase 0; records the runtime environment at project initialization.

### Operating System
- Type: {os_type} (Linux / macOS / Windows+WSL)
- Architecture: {arch} (x86_64 / arm64)

### Toolchain Versions
| Tool | Version | Detection Command |
|------|---------|-------------------|
| {tool} | {version} | {command} |

### Port Usage
| Port | Service | Status |
|------|---------|--------|
| {port} | {service} | listening / free |

### Environment Variable Requirements
| Variable | Purpose | Required |
|----------|---------|----------|
| {VAR_NAME} | {purpose} | yes/no |
```

# Environment & Deployment Notes Template

**Frontmatter**: follow `yaml-frontmatter-standard.md`, with `phase: "project-init"` and `title: "Environment & Deployment Notes"`

## Body Structure

```markdown
# 环境与部署备忘

## Environment List

| Environment | Purpose | URL | Notes |
|------|------|-----|---------|
| {env} | {purpose} | {url} | {notes} |

## Environment Differences

| Config Item | Dev | Staging | Prod |
|--------|------|------|------|
| {config} | {dev} | {staging} | {prod} |

## Required Environment Variables

| Variable | Purpose | Required | Default | Example |
|--------|------|------|--------|------|
| {VAR_NAME} | {purpose} | yes/no | {default} | {example} |

## Local Development Setup

### Prerequisites

{tools and version requirements}

### Startup Steps

1. {step-1}
2. {step-2}
3. {step-3}

### Common Ports

| Port | Service | Description |
|------|------|------|
| {port} | {service} | {description} |

## CI/CD

{CI/CD tools and process highlights}

## Containerization

{Docker/K8s configuration highlights and notes}

## Change Log

| Date | Feature | Changes |
|------|------|---------|
| {date} | {feature-id} | {change} |
```

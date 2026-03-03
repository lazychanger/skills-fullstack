# Task Document Template

Create immediately when a requirement starts; tracks progress through each phase.

## YAML Frontmatter

```yaml
---
name: "{feature-id}: {requirement title}"
overview: "{one-sentence requirement summary}"
status: "in progress"
progress: 0%
created: "{YYYY-MM-DD}"
updated: "{YYYY-MM-DD}"
feature: "{feature-id}"
author: "agent:fullstack-dev"
todos:
  - id: phase-2
    content: "Requirement analysis"
    status: pending
  - id: phase-3
    content: "Technical design"
    status: pending
  - id: phase-4
    content: "Coding implementation"
    status: pending
  - id: phase-5
    content: "Testing"
    status: pending
  - id: phase-6
    content: "Code review"
    status: pending
  - id: phase-7
    content: "Change log"
    status: pending
  - id: phase-8
    content: "Documentation maintenance & registration"
    status: pending
---
```

## Body Structure

```markdown
# {feature-id}: {requirement title}

## Progress Log

### {YYYY-MM-DD} Phase N completed
- Completed: {deliverables for this phase}
- Outputs: {list of file paths}
- Blockers/Risks: {none / description}
```

## Update Rules

- **Creation**: Create immediately after feature-id is determined in Phase 2, set the todo for phase-2 to `in_progress`
- **Phase completion**: Mark the corresponding todo as `completed`, set the next phase’s todo to `in_progress`, recalc `progress` (completed count / 7 × 100%), append to progress log
- **Archive**: After Phase 8, set `status` to "completed" and `progress` to `100%`

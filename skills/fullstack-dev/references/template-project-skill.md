# Project SKILL.md Template

Template for the main index file of a project Skill.

**Frontmatter**: Use the Skill standard frontmatter (`name` + `description`), see SKILL.md specification.

## Body Structure

```markdown
# {project name}

{Project overview: 1–2 paragraphs describing project purpose, core features, and tech stack}

## Tech Stack

- Language: {language} {version}
- Framework: {framework} {version}
- Database: {database}
- Other: {other}

## Module Index

| Module ID | Name | Responsibility | Has API |
|-----------|------|----------------|---------|
| {module-id} | {module name} | {one-sentence description} | yes/no |

## Documentation Navigation

- [Tech Stack](references/tech-stack.md)
- [Project Structure](references/project-structure.md)
- [Coding Standards](references/code-standards.md)
- [Data Model](references/data-model.md)
- [Module Dependencies](references/dependency-graph.md)
- [Change Log](references/{year}-changelog.md)
- [Common Conventions](references/common/conventions.md)
- [Knowledge Base](references/knowledge/)
```

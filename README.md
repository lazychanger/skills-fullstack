# skills-fullstack

[中文文档](README_zh.md)


## Fullstack Dev Skill

This repository contains the **fullstack-dev** skill, a standardized framework
for a general-purpose full‑stack software engineer to autonomously execute
requirements from project initialization through documentation maintenance.
The skill is technology‑agnostic and prescribes a nine‑phase lifecycle
(Phase 0–8) with defined artifacts stored in a `skills/<repo-name>/` layout.

Developers or AI agents use the skill when starting new projects, implementing
features, refactoring existing code, or keeping project documentation up‑to‑date.
Each phase generates or updates markdown documents following strict YAML
frontmatter and versioning conventions, and the process includes automated
linting, commit generation, and project registration steps.

For full details see `skills/fullstack-dev/SKILL.md` and the reference files
under `skills/fullstack-dev/references/`.

---

## Repository Structure

```
skills/
  fullstack-dev/
    SKILL.md
    references/       # phase guides, templates, and conventions
    scripts/          # tooling such as lint-skill.sh
```

Each project using the skill will create a parallel `skills/<repo-name>/`
directory containing generated and handwritten documents for that specific
repository. A symbolic link from `.claude/skills/<repo-name>` allows Claude and
other agents to discover the skill data.

## Getting Started

> **Quick launch:** you can start using the skill infrastructure with the
> following one‑liner:
>
> ```bash
> npx openskills    # launch the interactive skill CLI
> npx skills        # alias for the same command
> ```
>
> Both commands are equivalent and will guide you through the initial project
> registration and subsequent phase actions.
>
> ### Installing this skill
>
> To add the `fullstack-dev` skill from this repository to another project,
> run:
>
> ```bash
> npx openskills install lazychanger/skills-fullstack
> # or use the built‑in alias:
> npx skills install lazychanger/skills-fullstack
> ```
>
> This fetches the latest metadata and templates from the repository and makes
> the skill available in the target project. You can also specify a Git URL or
> local path if needed.

1. **Initialize a project** by running Phase 0 according to
   `references/phase-0-project-init.md`. This will scaffold the directory
   structure, collect baseline information, and register the skill.

1. **Initialize a project** by running Phase 0 according to
   `references/phase-0-project-init.md`. This will scaffold the directory
   structure, collect baseline information, and register the skill.
2. **Develop features** following the nine‑phase workflow described in the
   skill. Create a `features/{feature-id}/` subdirectory for each new
   requirement, and update documents at each phase.
3. **Run the linter** (`scripts/lint-skill.sh`) before committing to ensure all
   markdown files conform to the frontmatter and formatting rules.
4. **Commit automatically**—Phase 4, 7, and 8 generate Conventional Commits
   which you can review and push.

## How to Use

The skill may be consumed by humans reading the documentation or by AI
agents orchestrating development. Typical usage involves:

- Reading `SKILL.md` to understand project modules and conventions.
- Consulting phase-specific references when performing actions.
- Maintaining `knowledge/` and `common/` directories to capture project-wide
  knowledge and shared schemas.

## Contributing

Pull requests should update the skill’s own documentation and related tests.
When modifying the workflow, update the reference phase guides and add
examples demonstrating the new behavior.

## License

This repository is licensed under the MIT License. See `LICENSE` for details.

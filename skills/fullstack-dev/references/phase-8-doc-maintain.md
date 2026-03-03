# Phase 8: Documentation Maintenance and Registration

Ensure all documents are synchronized and perform quality checks.

## Trigger Condition

Phase 7 change log is complete.

## On‑demand Reads

| Trigger | File to read |
|---------|--------------|
| Always (index sync) | `SKILL.md` |
| To verify module index consistency | file list under `modules/` directory |
| To validate OpenAPI references | `openapi.yaml` |

This phase is primarily about writing and validation; the read scope is minimal.

## Steps

### Step 1: Conflict detection & merge strategy

**Core principle:** Never overwrite blindly; always apply changes incrementally based on the latest version.

**Conflict detection protocol:**

1. During Phase 1 (context loading), record the modification time (mtime) of all files read
2. Before writing a file, recheck the target file’s mtime
3. If the mtime differs (file modified externally):
   a. Fetch the latest file contents
   b. Compare differences between the agent’s changes and the external changes
   c. Merge section by section:
      - New sections: append directly
      - Sections modified by both sides: keep both changes; if semantic conflict arises, mark it
   d. For conflicts that cannot be auto‑merged, insert markers:
      ```
      <!-- CONFLICT START: {agent-id} vs external @ {timestamp} -->
      [Agent version]
      ---
      [External version]
      <!-- CONFLICT END -->
      ```
   e. Notify the user to manually resolve marked conflicts

**Merge write order:**
1. Update requirement documents under features/ (lowest impact)
2. Then update modules/ and global documents
3. Finally update the SKILL.md index

### Step 2: Sync SKILL.md module index

Inspect all `.md` files in `modules/` directory and ensure the SKILL.md index corresponds one‑to‑one:
- New module → append to index
- Deleted module → remove from index (mark as deprecated instead of deleting)
- Module info changed → update index description

### Step 3: Symlink validation

```bash
# verify the symlink exists and is valid
if [ ! -L ".claude/skills/<repo-name>" ]; then
    mkdir -p .claude/skills
    ln -s ../../skills/<repo-name> .claude/skills/<repo-name>
fi
```

### Step 4: Update AGENTS.md

Register or update the project Skill in the target project's `AGENTS.md` under `<available_skills>`:

```xml
<skill>
<name>{repo-name}</name>
<description>Updated project description including module list and latest features</description>
<location>project</location>
</skill>
```

### Step 5: Automated validation (`lint-skill.sh`)

Run `scripts/lint-skill.sh <skills/<repo-name>>` to check:

- [ ] All `.md` files contain valid YAML frontmatter (required fields present)
- [ ] SKILL.md exists and its name matches the directory name
- [ ] Required directories exist (`references/`, `common/`, `knowledge/`, `modules/`, `features/`)
- [ ] openapi.yaml exists and its $ref paths point to real files
- [ ] Each `.md` under modules/ has a corresponding `.openapi.yaml` (if the module has APIs)
- [ ] SKILL.md module index matches modules/ files
- [ ] dependency-graph.md exists

**Validation failure handling:**
- Missing/invalid frontmatter → auto-complete/fix
- Missing files → create a minimal skeleton file
- Invalid $ref paths → report and fix
- Index inconsistency → auto-sync

## Deliverables

- Updated `SKILL.md` index
- Symlink (created/validated)
- AGENTS.md (updated)
- lint validation report

### Step 6: Phase commit

Generate and submit a semantic commit (user confirmation required):

- Format: `chore(skills): update {repo-name} project docs for {feature-id}`
- Commit scope: project Skill documents + AGENTS.md

## Exit Criteria

- lint-skill.sh checks all pass
- AGENTS.md updated
- Symlink is valid
- No unresolved document conflicts
- Documents committed (after user confirmation)
- task.md updated: phase-8 status `completed`, status changed to "completed", progress 100%, progress log appended

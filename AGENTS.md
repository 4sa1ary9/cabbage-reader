# Agent Instructions

This repository contains one open-source Agent Skill: `cabbage-reader`.

## Structure

```text
skills/cabbage-reader/SKILL.md
skills/cabbage-reader/references/
skills/cabbage-reader/evals/
```

Keep `SKILL.md` concise and move long operational recipes into `references/`.

## Editing Rules

- Preserve the skill name `cabbage-reader`.
- Keep YAML frontmatter valid.
- The `description` field must explain both what the skill does and when it should trigger.
- Keep install scripts dependency-light.
- Do not add generated caches, virtual environments, `node_modules`, or package lockfiles unless a real package manager is introduced.

## Validation

Run before committing:

```powershell
.\scripts\validate.ps1
```

If you edit examples or docs only, still run the validator because `SKILL.md` frontmatter is the critical loading path.

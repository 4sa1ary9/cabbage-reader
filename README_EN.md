# cabbage-reader

`cabbage-reader` is an Agent Skill for maintaining paper-reading notes in an Obsidian-style research vault.

It was built for workflows where "read this paper" means more than summarizing a PDF: the agent must inspect local vault rules, source PDFs, TeX assets, official project material, existing notes, wiki links, image paths, formulas, tables, and indexes before producing a durable Markdown note.

Chinese README: [README.md](README.md)

## What It Does

- Creates or rewrites source-grounded Chinese paper notes for AI research.
- Routes work between LLM/agent notes and computer-vision/segmentation notes.
- Preserves domain structure such as `Upskilling/` and `Graduate/`.
- Uses source evidence from PDFs, appendices, TeX source, project pages, code, and datasets.
- Manages Obsidian-friendly figures under `assets/reading/<paper>/README/`.
- Adds or checks wiki links, index entries, formulas, tables, and verification summaries.

## Repository Layout

```text
cabbage-reader/
├── README.md
├── README_EN.md
├── LICENSE
├── AGENTS.md
├── examples/
│   └── prompts.md
├── scripts/
│   ├── install.ps1
│   ├── install.sh
│   └── validate.ps1
└── skills/
    └── cabbage-reader/
        ├── SKILL.md
        ├── evals/
        │   └── evals.json
        └── references/
            └── figure_extraction.md
```

The skill itself lives at `skills/cabbage-reader/SKILL.md`.

## Install

### Codex

PowerShell:

```powershell
git clone git@github.com:4sa1ary9/cabbage-reader.git
cd cabbage-reader
.\scripts\install.ps1 -Agent codex
```

Bash:

```bash
git clone git@github.com:4sa1ary9/cabbage-reader.git
cd cabbage-reader
./scripts/install.sh codex
```

This installs to:

```text
~/.codex/skills/cabbage-reader/
```

### Claude Code

PowerShell:

```powershell
.\scripts\install.ps1 -Agent claude
```

Bash:

```bash
./scripts/install.sh claude
```

This installs to:

```text
~/.claude/skills/cabbage-reader/
```

### Project-Local Agent Skills

Install into the current repository:

```powershell
.\scripts\install.ps1 -Agent project -ProjectPath D:\Source\Vault
```

This creates:

```text
D:\Source\Vault\.agents\skills\cabbage-reader\
```

## Manual Install

Copy the skill directory to your agent's skills folder:

```text
skills/cabbage-reader/
```

Common destinations:

```text
Codex:       ~/.codex/skills/cabbage-reader/
Claude Code: ~/.claude/skills/cabbage-reader/
Project:     ./.agents/skills/cabbage-reader/
```

Restart or reload your agent after installation if it does not detect new skills automatically.

## Example Prompts

```text
Use cabbage-reader to rewrite Upskilling/notes/react.md from the local PDF and existing wiki links. Keep the note Chinese, explain the agent loop, verify image paths, and update the index only if needed.
```

```text
Use cabbage-reader to create a Graduate crack segmentation note from Graduate/raw/my-paper.pdf. Choose the right category from notes/INDEX.md, extract useful figures, explain loss terms and topology metrics, then verify links.
```

```text
Use cabbage-reader to audit Graduate/notes/general/u-net.md for source grounding, broken asset links, formula explanations, duplicated wiki concepts, and missing related wiki links.
```

More examples are in [examples/prompts.md](examples/prompts.md).

## Validate

Run the lightweight validator:

```powershell
.\scripts\validate.ps1
```

It checks:

- `SKILL.md` frontmatter
- required `name` and `description`
- frontmatter length constraints
- `evals/evals.json` JSON syntax
- expected reference files

## Design Notes

`cabbage-reader` follows the Agent Skills convention: a skill is a directory containing a `SKILL.md` file with YAML frontmatter and Markdown instructions. The `description` is intentionally trigger-rich because many agents decide whether to load a skill from that field alone.

The main `SKILL.md` stays focused on workflow and decision rules. Long operational details, such as PDF figure extraction, live in `references/` and are loaded only when needed.

## Limitations

- The skill expects a local Markdown or Obsidian-style vault.
- It does not download papers automatically unless the user asks and the environment has network access.
- It does not create Python environments inside the vault.
- Figure extraction may need `PyMuPDF`, but the skill tells the agent to install tooling outside the vault.

## License

MIT.

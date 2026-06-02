# cabbage-reader

`cabbage-reader` is an Agent Skill for maintaining paper-reading notes, wiki concepts, and learning-oriented knowledge bases in an Obsidian-style research vault.

It was built for workflows where "read this paper" means more than summarizing a PDF: the agent must read candidate repository READMEs to decide where the material belongs, then inspect source PDFs, TeX assets, official project material, existing notes, wiki links, image paths, formulas, tables, and indexes before producing a durable Markdown note or wiki page.

Chinese README: [README.md](README.md)

## What It Does

- Creates or rewrites source-grounded Chinese paper notes for AI research.
- Classifies target repositories by reading their README files instead of hardcoding folder names.
- Preserves each knowledge repository's own scope, layout, asset rules, and index rules.
- Uses source evidence from PDFs, appendices, TeX source, project pages, code, and datasets.
- Manages Obsidian-friendly figures according to local README rules and nearby notes.
- Adds or checks wiki links, index entries, formulas, tables, and verification summaries.
- Decides whether a new concept is important enough for a wiki page; important concepts get a fable-style opening before the formal explanation.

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
Use cabbage-reader to add this Toolformer-style agent paper to my vault. Read each candidate repository README first, decide where it belongs, then create or update the Chinese note with source-grounded method analysis, wiki links, and verification.
```

```text
Use cabbage-reader to create a note for this industrial defect detection paper. Use the repository README files to choose the target repository, extract useful figures, explain loss terms and topology or anomaly metrics, then update the index if needed.
```

```text
Use cabbage-reader to create a wiki page for this important concept if it is worth long-term learning. If it passes the importance gate, start the wiki page with a fable-style opening, then explain the concept formally.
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

The current design uses README-driven routing. The skill does not define in advance what `Upskilling` or `Graduate` mean. Instead, it tells the agent to read each candidate knowledge repository's README, extract its scope rules, and classify the material from those rules.

## Limitations

- The skill expects a local Markdown or Obsidian-style vault.
- It does not download papers automatically unless the user asks and the environment has network access.
- It does not create Python environments inside the vault.
- Figure extraction may need `PyMuPDF`, but the skill tells the agent to install tooling outside the vault.

## License

MIT.

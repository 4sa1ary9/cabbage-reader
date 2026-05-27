---
name: cabbage-reader
description: 专为 Obsidian research Vault 维护 AI、LLM、agent、multimodal、computer vision 和 segmentation 论文阅读笔记。Use this skill whenever the user asks to read, rewrite, optimize, audit, or create paper notes in Upskilling or Graduate; inspect local AGENTS and README rules first, ground claims in PDFs, TeX source, official project materials, code, and datasets, manage figures, assets, wiki links, and indexes, and write mainly in Chinese.
license: MIT
compatibility: Works best with a local Markdown or Obsidian vault, filesystem search, PDF or TeX source files, and optional PyMuPDF for figure extraction.
metadata:
  version: "0.1.0"
  author: "4sa1ary9"
---

# Cabbage Reader

Cabbage Reader turns paper sources into durable Obsidian knowledge-base notes. It is not a generic blog-writing skill. Its job is to preserve evidence, follow the local vault structure, and produce notes that remain useful for later research, wiki extraction, and cross-domain Q&A.

## First Principle

Treat the repository rules and local source files as the authority.

Before writing or rewriting a note, inspect the local instructions in this order when they exist:
1. Repository-level `AGENTS.md`
2. Repository-level `KNOWLEDGE_BASE.md`
3. Domain-level `AGENTS.md`
4. Domain-level `notes/README.md`
5. Domain-level `notes/INDEX.md`
6. Nearby existing notes in the same domain or category

If these files disagree, prefer the most local current rule and the existing note organization. Do not force an old template onto a domain that has already evolved.

## Domain Routing

Use the paper topic and target path to decide the domain.

- `Upskilling/`: language-model, LLM, NLP, agent, tool use, alignment, retrieval, benchmark, long-context, synthetic data, distillation, and deployment papers.
- `Graduate/`: computer vision, medical image analysis, crack segmentation, anomaly detection, topology, frequency modeling, segmentation architecture, and reproduction engineering papers.
- Cross-domain papers: keep the note in the domain where the user or existing index places it, then add cross-domain links only when the connection is genuinely useful.

Avoid weak links. Shared generic words are not enough; link across domains when the paper touches vision-language models, multimodal reasoning, foundation models for segmentation, LLM-assisted annotation, synthetic data, distillation, evaluation design, or agentic visual workflows.

## Vault Layout

Follow the current domain structure rather than creating a new one.

Common domain model:

```text
<domain>/
├── raw/       # source material
├── notes/     # compiled paper notes
├── wiki/      # reusable concepts
├── outputs/   # generated reports and artifacts
├── assets/    # local note attachments
└── README.md
```

Default source locations:

- Paper PDF: `raw/<paper>.pdf`
- TeX or figure source: `raw/<paper>_Source/`, `raw/<paper> TeX Source/`, `raw/<paper>/TeX Source/`, or the domain's existing convention
- Upskilling note: usually `notes/<paper>.md`
- Graduate note: usually `notes/<category>/<paper>.md` when the index uses categories such as `general`, `crack`, or `anomaly`
- Assets: `assets/reading/<paper>/README/`

Never create reusable tool environments, package caches, virtual environments, `node_modules`, `.tools`, or similar machine-local artifacts inside the vault. Use `C:\Users\Administrator\AppData\Local\Codex\tools\obsidian\` for temporary tooling.

## Source Grounding

Build every substantive claim from evidence:

- Main paper PDF
- Appendix or supplementary material
- TeX source and original figure files
- Official project page, code repository, dataset card, benchmark specification, or author clarification
- Existing local notes and wiki pages, when they are already grounded

If the paper does not provide enough detail, say that explicitly. Do not fill missing training recipes, data proportions, hyperparameters, or deployment costs from general field knowledge. If you infer something from surrounding evidence, label it as an inference.

## Operating Workflow

Use this sequence for paper-note tasks:

1. **Inspect local rules and existing style.** Read the domain guidance and one or two nearby notes before writing.
2. **Inventory sources.** Confirm the note path, PDF path, available source images, appendix, code, dataset, and current assets.
3. **Read for mechanism.** Extract the paper's problem, assumptions, data flow, supervision, objective, architecture, training, inference, experiments, ablations, and limitations.
4. **Curate figures and tables.** Prefer original high-quality figures from TeX source or official materials. Use PDF crops only when better assets are unavailable. Convert tables to Markdown when practical.
5. **Write or update the note.** Preserve useful user edits and local style. Rewrite only the sections needed for the task.
6. **Extract and link concepts.** Link the first meaningful explanation of reusable concepts to `wiki/`. Create or update wiki pages only when the concept recurs or the user asks.
7. **Update indexes when appropriate.** Touch `notes/INDEX.md` only when adding or relocating indexable knowledge.
8. **Verify before finishing.** Check image paths, links, formulas, tables, headings, and source grounding.

## Note Structure

Prefer this structure for new or substantially rewritten paper notes, while matching local examples when an existing note has a stable style:

```markdown
# Paper title in Chinese or bilingual form
> **论文**：[paper.pdf](../raw/paper.pdf)
> **作者**：
> **发表**：
> **项目/代码**：
> **阅读时长**：
> **难度**：
> **前置知识**：

## TL;DR
## 论文概述
## 背景与动机
## 核心方法
## 训练目标与数据管线
## 推理与部署行为
## 实验分析
## 深度理解问答
## 总结、局限与适用场景
## 相关 Wiki 索引
```

Notes may omit a section only when the paper truly does not cover it. For example, a pure prompting paper may have no learned training objective, but it should still explain prompt-time data flow and supervision from demonstrations or environment feedback.

## Writing Standards

Write mainly in Chinese unless the user requests otherwise. Keep key technical terms in the format `English term（中文解释）` or the domain's existing equivalent at first mention.

Make the note readable for a Chinese reader who may not be comfortable reading the original English paper:

- Explain a module the first time it appears: what it is, its input and output, what problem it solves, and why the authors designed it this way.
- Explain formulas with two layers: symbol-level meaning and intuition-level purpose.
- Separate claims proven by the paper from assumptions, implementation choices, and speculation.
- Avoid empty praise, generic AI-style transitions, and unsupported judgments.
- Do not use formulas inside backticks. Use `$...$` and `$$...$$`.
- Do not pile up scores. Explain what each result says about the design choice.

## Core Method Requirements

The `核心方法` section should start with data flow, not formulas.

Always distinguish:

- Training-time data flow
- Inference-time data flow
- Supervision from human labels or collected data
- Automatically constructed supervision or preference signals
- Model architecture versus loss/objective versus data construction versus decoding or deployment mechanism

When a symbol is easy to confuse, explain it separately near the formula. Do not assume the reader can infer notation from the paper.

## Upskilling Checklist

For LLM, NLP, agent, tool-use, retrieval, alignment, or benchmark papers, analyze these when applicable:

- Tokenizer and vocabulary design
- Model architecture: decoder-only Transformer, encoder-decoder, MoE, retrieval, memory, state-space module, tool-use controller, or agent loop
- Positional encoding, RoPE, context extension, memory, or long-context mechanism
- Pretraining objective and corpus construction
- Post-training: SFT, RLHF, DPO, ORPO, rejection sampling, distillation, tool-use tuning, safety tuning
- Synthetic data generation, filtering, deduplication, curriculum, and preference data
- Inference strategy: KV cache, speculative decoding, routing, retrieval, tool calls, test-time scaling, planning loop
- Deployment trade-offs: parameters, activated parameters, FLOPs, tokens, latency, throughput, memory, serving complexity, and context length
- Evaluation reliability: benchmark category, metric meaning, contamination risk, task success definition, agent safety boundary

For agent papers, explicitly identify the loop: task input, state, thought or plan, action, tool/environment observation, memory update, stopping condition, and failure modes.

## Graduate Checklist

For CV, medical image, crack segmentation, anomaly detection, topology, or frequency-domain papers, analyze these when applicable:

- Image, mask, patch, label, skeleton, boundary, graph, or topology representation
- Encoder-decoder structure, backbone, skip connections, attention, Transformer, Mamba, GNN, frequency branch, or topology branch
- Training targets: native dataset labels versus labels automatically generated from masks, boundaries, skeletonization, distance transforms, affinity fields, or pseudo-labels
- Loss terms: BCE, Dice, IoU, Tversky, clDice, topology loss, contrastive loss, distillation, hard feature loss
- Metrics aligned to the paper's stated goal: Dice, IoU, F1, AU-ROC, AU-PRO, clDice, Betti Error, APLS, TLTS, CTS, latency, memory, throughput
- Qualitative phenomena: fracture, adhesion, missed detection, false detection, boundary thickening, topology break, small-object disappearance, long-range continuity failure
- Dataset split, annotation quality, resolution, augmentation, patching, and inference stitching
- Reproduction risks: unavailable code, missing hyperparameters, dataset preprocessing, thresholding, post-processing, and hardware assumptions

## Figures and Tables

Use figures to teach mechanism, not to decorate the note.

For each retained figure, explain:

- What the figure shows
- What claim or design choice the authors are using it to support
- Which section of the paper or source file it came from, when useful

Prefer source images in this order:

1. TeX source or official project assets
2. Clean PDF crops
3. Screenshots, only when no better source exists

Use relative links from the note location, such as:

- `../assets/reading/<paper>/README/fig1_arch_overview.png` from `Upskilling/notes/<paper>.md`
- `../../assets/reading/<paper>/README/fig1_arch_overview.png` from `Graduate/notes/<category>/<paper>.md`

When figure extraction is needed, read `references/figure_extraction.md`.

## Wiki and Index Rules

Use wiki links where they help the future reader:

- Link a concept at the first place where it is explained, not only in a final index.
- If a concept already has a wiki page, link to it instead of duplicating a long definition.
- If the same concept appears across multiple notes, consider creating or updating a wiki page.
- Keep single-paper details in `notes/`; keep reusable mechanisms in `wiki/`.
- Put temporary comparisons, Q&A, or health-check reports in `outputs/`; fold durable knowledge back later.

Update `notes/INDEX.md` when adding a new note or changing its location, topic, source PDF, or TeX-source availability.

## Verification Checklist

Before reporting completion, check the changed files:

- The note follows the domain's current path and naming convention.
- Image links resolve from the note's directory.
- Local wiki links use correct relative paths and angle brackets where paths contain spaces or punctuation.
- Important formulas use LaTeX and have symbol plus intuition explanations.
- Tables are Markdown when practical.
- Figure captions explain both content and purpose.
- Claims are grounded in paper evidence or clearly marked as inference.
- `notes/INDEX.md` is updated when needed.
- No local tool cache or dependency folder was created inside the vault.

Report what was changed, what was verified, and any missing evidence or residual risk.

---
name: cabbage-reader
description: 专为 Obsidian research Vault 维护 AI 论文阅读笔记、wiki 知识点和学习型知识库。Use this skill whenever the user asks to read, rewrite, optimize, audit, or create paper notes or wiki pages; classify target repositories by reading each candidate repository's README instead of hardcoding folder names, ground claims in PDFs, TeX source, official project materials, code, and datasets, manage figures, assets, wiki links, indexes, and add a fable-style opening to important wiki concepts.
license: MIT
compatibility: Works best with a local Markdown or Obsidian vault, filesystem search, PDF or TeX source files, and optional PyMuPDF for figure extraction.
metadata:
  version: "0.2.0"
  author: "4sa1ary9"
---

# Cabbage Reader

Cabbage Reader turns paper sources into durable Obsidian knowledge-base notes. It is not a generic blog-writing skill. Its job is to preserve evidence, follow the local vault structure, and produce notes that remain useful for later research, wiki extraction, and cross-repository Q&A.

## First Principle

Treat the repository rules and local source files as the authority.

Before writing or rewriting a note, inspect the local instructions in this order when they exist:
1. Repository-level `AGENTS.md`
2. Repository-level `KNOWLEDGE_BASE.md`
3. Candidate knowledge-repository `README.md`
4. Candidate repository `AGENTS.md`
5. Candidate repository `notes/README.md`
6. Candidate repository `notes/INDEX.md`
7. Nearby existing notes in the selected repository or category

If these files disagree, prefer the most local current rule and the existing note organization. Do not force an old template onto a repository that has already evolved.

## README-Driven Repository Routing

Do not hardcode repository names as the routing rule. Use each candidate repository's README as the source of truth.

When the user asks to add or place knowledge:

1. If the user gives an explicit target path, use it, then read that repository's README to obey its local rules.
2. If the target is not explicit, list candidate top-level knowledge repositories under the vault root. A candidate usually has a `README.md`, `notes/`, `wiki/`, `raw/`, or `outputs/`.
3. Read each candidate README and extract its **收纳边界**: what belongs there, what does not, source layout, note layout, wiki rules, and asset rules.
4. Compare the paper or knowledge item against those README rules.
5. Pick the repository whose README most directly matches the item's primary purpose.
6. If two repositories both match, choose by primary research goal, not by incidental keywords.
7. If the README rules are missing or ambiguous, propose the placement and explain which README sentence or absence caused the uncertainty before editing.

Cross-repository links should be useful for later research. Do not add weak links just because two notes share a generic term.

## Vault Layout

Follow the selected repository's README rather than creating a new structure.

Many vaults use a structure like this, but treat it as a fallback, not a rule that overrides README instructions:

```text
<knowledge-repository>/
├── raw/       # source material
├── notes/     # compiled paper notes
├── wiki/      # reusable concepts
├── outputs/   # generated reports and artifacts
├── assets/    # local note attachments
└── README.md
```

Default source locations:

- Paper PDF: follow the selected repository README, often `raw/<paper>.pdf`
- TeX or figure source: follow the selected repository README, often `raw/<paper>_Source/`, `raw/<paper> TeX Source/`, or `raw/<paper>/TeX Source/`
- Note path: follow the selected repository README and existing `notes/INDEX.md`
- Assets: follow the selected repository README and nearby notes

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

1. **Resolve repository placement.** Read candidate repository READMEs and choose the target by their stated scope.
2. **Inspect local rules and existing style.** Read selected repository guidance and one or two nearby notes before writing.
3. **Inventory sources.** Confirm the note path, PDF path, available source images, appendix, code, dataset, and current assets.
4. **Read for mechanism.** Extract the paper's problem, assumptions, data flow, supervision, objective, architecture, training, inference, experiments, ablations, and limitations.
5. **Curate figures and tables.** Prefer original high-quality figures from TeX source or official materials. Use PDF crops only when better assets are unavailable. Convert tables to Markdown when practical.
6. **Write or update the note.** Preserve useful user edits and local style. Rewrite only the sections needed for the task.
7. **Extract and link concepts.** Link the first meaningful explanation of reusable concepts to `wiki/`. Create or update wiki pages only when the concept passes the importance gate or the user asks.
8. **Update indexes when appropriate.** Touch `notes/INDEX.md` only when adding or relocating indexable knowledge.
9. **Verify before finishing.** Check image paths, links, formulas, tables, headings, and source grounding.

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

Write mainly in Chinese unless the user requests otherwise. Keep key technical terms in the format `English term（中文解释）` or the selected repository's existing equivalent at first mention.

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

## LLM, Agent, and AI Learning Checklist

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

## Crack and Industrial Defect Vision Checklist

For crack detection, crack segmentation, industrial defect detection, industrial anomaly detection, topology, or frequency-domain papers, analyze these when applicable:

- Image, mask, patch, label, skeleton, boundary, graph, or topology representation
- Encoder-decoder structure, backbone, skip connections, attention, Transformer, Mamba, GNN, frequency branch, or topology branch
- Training targets: native dataset labels versus labels automatically generated from masks, boundaries, skeletonization, distance transforms, affinity fields, or pseudo-labels
- Loss terms: BCE, Dice, IoU, Tversky, clDice, topology loss, contrastive loss, distillation, hard feature loss
- Metrics aligned to the paper's stated goal: Dice, IoU, F1, AU-ROC, AU-PRO, clDice, Betti Error, APLS, TLTS, CTS, latency, memory, throughput
- Qualitative phenomena: fracture, adhesion, missed detection, false detection, boundary thickening, topology break, small-object disappearance, long-range continuity failure
- Dataset split, annotation quality, resolution, augmentation, patching, and inference stitching
- Reproduction risks: unavailable code, missing hyperparameters, dataset preprocessing, thresholding, post-processing, and hardware assumptions

Use this checklist for content analysis only. Do not use it as a folder-routing shortcut. Repository placement still comes from README rules.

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

Use relative links from the note location. Derive the correct path from the selected repository README and nearby notes.

When figure extraction is needed, read `references/figure_extraction.md`.

## Wiki and Index Rules

Use wiki links where they help the future reader:

- Link a concept at the first place where it is explained, not only in a final index.
- If a concept already has a wiki page, link to it instead of duplicating a long definition.
- If the same concept appears across multiple notes, consider creating or updating a wiki page.
- Keep single-paper details in `notes/`; keep reusable mechanisms in `wiki/`.
- Put temporary comparisons, Q&A, or health-check reports in `outputs/`; fold durable knowledge back later.

Update `notes/INDEX.md` when adding a new note or changing its location, topic, source PDF, or TeX-source availability.

## Important Knowledge Gate and Fable Opening

When adding a new wiki knowledge point, first decide whether it is important enough to become durable learning material.

Pass the gate when the concept has at least one strong reason:

- It appears across multiple notes or is likely to recur.
- It explains a foundation mechanism, architecture pattern, training objective, evaluation method, safety boundary, or deployment trade-off.
- It helps a reader understand AI development, research direction, or practical AI engineering beyond one paper.
- It changes how a learner should think, compare methods, debug systems, or design future experiments.
- It is a graduate-level concept that benefits from a deeper metaphor before formal explanation.

Do not create or expand a wiki page for a passing mention, a single-paper implementation detail, a generic term with no learning value, or a concept that the selected repository README says does not belong there. In those cases, keep the explanation inside the paper note or mention it as a future candidate.

For every wiki concept that passes the gate, add a fable-style opening immediately after the title and before the formal definition. Use this exact prompt as the generation brief, replacing `某某` with the target field:

```text
我希望你从「某某」领域里选一个大概研究生水平的概念。然后通过写一个寓言的方式，间接地把这个概念完整讲出来。最好一直到快结尾时，人才会慢慢意识到这个概念究竟是什么。然后在故事之后，再补一段解释，把你刚才真正要讲的概念说清楚。
```

Do not paste the prompt into the wiki page unless the user asks. Write the result as:

```markdown
# 概念名
## 寓言
[A short fable that reveals the concept indirectly near the end.]

## 概念解释
[State the real concept clearly, then continue with definition, mechanism, why it matters, usage in papers, common confusions, and related notes.]
```

The fable should clarify the concept through structure and causality, not through decorative storytelling. Keep it concise enough that the formal explanation remains the main value of the wiki page.

## Verification Checklist

Before reporting completion, check the changed files:

- The note follows the selected repository's current path and naming convention.
- Repository placement is justified by the selected repository README, not hardcoded folder assumptions.
- Image links resolve from the note's directory.
- Local wiki links use correct relative paths and angle brackets where paths contain spaces or punctuation.
- Important formulas use LaTeX and have symbol plus intuition explanations.
- Tables are Markdown when practical.
- Figure captions explain both content and purpose.
- Claims are grounded in paper evidence or clearly marked as inference.
- New wiki concepts pass the importance gate; if they pass, the page starts with a fable and formal explanation.
- `notes/INDEX.md` is updated when needed.
- No local tool cache or dependency folder was created inside the vault.

Report what was changed, what was verified, and any missing evidence or residual risk.

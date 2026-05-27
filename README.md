# cabbage-reader

`cabbage-reader` 是一个用于维护 Obsidian 风格研究知识库的 Agent Skill。它面向 AI 论文阅读笔记场景，尤其适合 LLM、AI Agent、多模态、计算机视觉和分割方向的本地论文知识库。

它解决的不是“把论文总结一下”这种单步任务，而是更完整的知识库维护流程：先读取本地规则，再检查 PDF、TeX Source、项目页、代码、已有笔记、wiki 链接、图片路径、公式、表格和索引，最后生成可长期维护的 Markdown 阅读笔记。

English README: [README_EN.md](README_EN.md)

## 功能

- 创建或改写有来源依据的中文 AI 论文阅读笔记。
- 根据论文主题在 LLM/Agent 和 CV/Segmentation 两类笔记流程之间切换。
- 保留类似 `Upskilling/`、`Graduate/` 这样的领域边界和本地目录规范。
- 优先使用 PDF、附录、TeX Source、官方项目页、代码仓库和数据集说明作为证据。
- 按 Obsidian 友好的方式管理图片资源，例如 `assets/reading/<paper>/README/`。
- 检查或补充 wiki 链接、索引项、公式解释、Markdown 表格和最终验证摘要。

## 仓库结构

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

Skill 本体位于：

```text
skills/cabbage-reader/SKILL.md
```

## 安装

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

安装位置：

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

安装位置：

```text
~/.claude/skills/cabbage-reader/
```

### 项目级安装

安装到当前项目的 `.agents/skills/`：

```powershell
.\scripts\install.ps1 -Agent project -ProjectPath D:\Source\Vault
```

生成目录：

```text
D:\Source\Vault\.agents\skills\cabbage-reader\
```

## 手动安装

也可以直接复制 skill 目录：

```text
skills/cabbage-reader/
```

常见目标路径：

```text
Codex:        ~/.codex/skills/cabbage-reader/
Claude Code:  ~/.claude/skills/cabbage-reader/
项目级:        ./.agents/skills/cabbage-reader/
```

如果 agent 没有自动发现新技能，安装后重启或重新加载 agent。

## 使用示例

```text
Use cabbage-reader to rewrite Upskilling/notes/react.md from the local PDF and existing wiki links. Keep the note Chinese, explain the agent loop, verify image paths, and update the index only if needed.
```

```text
Use cabbage-reader to create a Graduate crack segmentation note from Graduate/raw/my-paper.pdf. Choose the right category from notes/INDEX.md, extract useful figures, explain loss terms and topology metrics, then verify links.
```

```text
Use cabbage-reader to audit Graduate/notes/general/u-net.md for source grounding, broken asset links, formula explanations, duplicated wiki concepts, and missing related wiki links.
```

更多示例见 [examples/prompts.md](examples/prompts.md)。

## 验证

运行轻量验证脚本：

```powershell
.\scripts\validate.ps1
```

它会检查：

- `SKILL.md` frontmatter
- 必需字段 `name` 和 `description`
- frontmatter 长度约束
- `evals/evals.json` 是否为合法 JSON
- 必需的 reference 文件是否存在

## 设计说明

`cabbage-reader` 遵循 Agent Skills 的常见结构：一个 skill 是包含 `SKILL.md` 的目录，`SKILL.md` 顶部使用 YAML frontmatter 描述 `name` 和 `description`，正文写 agent 需要执行的工作流。

这里的 `description` 写得比较具体，是因为很多 agent 会先根据 description 判断是否加载 skill。它不仅要说明“这个 skill 做什么”，还要说明“什么时候应该用它”。

主 `SKILL.md` 只保留流程、决策规则和检查清单。较长的操作细节，例如 PDF 图表提取，放在 `references/` 里，只有需要时再读取。

## 限制

- 该 skill 默认面向本地 Markdown 或 Obsidian 风格知识库。
- 不会默认自动下载论文，除非用户明确要求且运行环境允许联网。
- 不会在知识库内部创建 Python 环境、依赖缓存或工具目录。
- 图表提取可能需要 `PyMuPDF`，但 skill 会要求 agent 把相关工具安装在知识库外部。

## 许可证

MIT。

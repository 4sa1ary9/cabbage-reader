# cabbage-reader

`cabbage-reader` 是一个用于维护 Obsidian 风格研究知识库的 Agent Skill。它面向 AI 论文阅读笔记、wiki 知识点沉淀和学习型知识库维护场景。

它解决的不是“把论文总结一下”这种单步任务，而是更完整的知识库维护流程：先读取各个知识仓库的 README 来判断材料应该放在哪里，再检查 PDF、TeX Source、项目页、代码、已有笔记、wiki 链接、图片路径、公式、表格和索引，最后生成可长期维护的 Markdown 阅读笔记或 wiki 页面。

English README: [README_EN.md](README_EN.md)

## 功能

- 创建或改写有来源依据的中文 AI 论文阅读笔记。
- 根据候选知识仓库的 README 判断材料归属，而不是在 Skill 里硬编码目录名称。
- 保留不同知识仓库自己的领域边界、目录规范、资产路径和索引规则。
- 优先使用 PDF、附录、TeX Source、官方项目页、代码仓库和数据集说明作为证据。
- 按本地 README 和附近笔记的方式管理 Obsidian 图片资源。
- 检查或补充 wiki 链接、索引项、公式解释、Markdown 表格和最终验证摘要。
- 判断新增知识点是否值得沉淀为 wiki；重要知识点会在 wiki 开头加入寓言式引入，再进入正式概念解释。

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
Use cabbage-reader to add this new Toolformer-style agent paper to my vault. Read each candidate repository README first, decide where it belongs, then create or update the Chinese note with source-grounded method analysis, wiki links, and verification.
```

```text
Use cabbage-reader to create a note for this industrial defect detection paper. Use the repository README files to choose the target repository, extract useful figures, explain loss terms and topology or anomaly metrics, then update the index if needed.
```

```text
Use cabbage-reader to create a wiki page for this important concept if it is worth long-term learning. If it passes the importance gate, start the wiki page with a fable-style opening, then explain the concept formally.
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

当前版本的核心设计是 README-driven routing：Skill 不负责提前规定 `Upskilling` 或 `Graduate` 分别放什么，而是要求 agent 读取每个候选知识仓库的 README，从 README 中提取收纳边界，再判断材料归属。

## 限制

- 该 skill 默认面向本地 Markdown 或 Obsidian 风格知识库。
- 不会默认自动下载论文，除非用户明确要求且运行环境允许联网。
- 不会在知识库内部创建 Python 环境、依赖缓存或工具目录。
- 图表提取可能需要 `PyMuPDF`，但 skill 会要求 agent 把相关工具安装在知识库外部。

## 许可证

MIT。

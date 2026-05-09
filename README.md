# Workspace Skill

`workspace` 是一个面向 Codex / AI 编程代理的工作区管理 skill。它的目标是：在任务开始产生多份文件、资料、草稿、输出或交接信息之前，先建立一个清晰、可延续、可交接的任务空间，避免上下文散乱和文件污染。

这个 skill 特别适合长期项目、研究任务、技能开发、文档产出、实验分析、代码排查等场景。它不仅会创建任务文件夹，还会强调如何维护 `SPACE.md`、`registry/current-state.md`、`handoff.md` 等低成本但高价值的上下文入口，让新的 LLM 会话或后续协作者能够快速接手。

## 解决的问题

在 AI 辅助工作中，一个任务往往会很快产生许多中间材料：

- 用户输入、约束、参考链接和原始文件；
- 临时草稿、分析笔记、实验日志和命令输出；
- 最终报告、补丁、导出文件或可复用技能；
- 需要留给下一轮会话的状态、风险和未完成事项。

如果这些内容直接堆在项目根目录，新的会话很难知道“从哪里读起”“哪些文件是权威状态”“哪些只是临时产物”。`workspace` skill 给这些材料一个固定的生命周期和目录边界，让任务过程可追踪、可清理、可复用。

## 什么时候使用

当任务满足以下任一条件时，建议使用这个 skill：

- 任务会创建或修改多份文件；
- 研究资料、过程笔记和最终输出需要分开保存；
- 工作可能跨多个回合，需要留下交接信息；
- 用户要求整理、结构化、隔离、归档或清理工作区；
- 需要让新的 LLM 会话理解一个成熟工作区；
- 正在创建、修改、测试或安装新的 Codex skill。

对于非常小的一次性修改，通常不需要单独创建 workspace，除非用户明确要求。

## 核心理念

`workspace` skill 的核心不是“多建几个文件夹”，而是建立一套轻量的工作秩序：

1. **先隔离，再产出**：把任务相关的草稿、日志、输入和输出放入任务空间，避免污染项目根目录。
2. **过程和结果分离**：中间材料保留在 workspace，稳定、可复用的成果再提升到正式目录。
3. **低成本交接**：通过短小、权威的入口文件，让下一位代理不用扫描全部文件也能接手。
4. **按任务类型组织**：研究、编码、文档、实验、技能开发等任务使用不同的默认结构。
5. **生命周期明确**：从 intake 到 context、work、handoff、close，每一步都有明确目的。

## 支持的 workspace 类型

这个 skill 内置了六类任务空间：

| 类型 | 适用场景 | 典型内容 |
| --- | --- | --- |
| `skill-development` | 创建、修改、测试 Codex skills | 需求、草稿、实现、测试记录、输出 |
| `research` | Web / 本地资料研究、来源对比、综合分析 | sources、notes、analysis、outputs |
| `coding` | 代码改动、bug 排查、实验性实现、验证日志 | repo、notes、logs、artifacts、outputs |
| `document` | DOCX、PPT、表格、PDF 或结构化写作任务 | source、working、renders、review、final |
| `experiment` | 原型、评估、数据处理、模型测试 | data、notebooks、runs、results、logs |
| `general` | 无法明确归类的混合任务 | inbox、notes、working、outputs、logs |

这些类型定义在 `references/workspace-types.md` 中。实际使用时，skill 会根据任务性质选择最合适的类型。

## 目录结构

本仓库中的主要文件如下：

```text
workspace/
├── SKILL.md
├── README.md
├── agents/
│   └── openai.yaml
├── assets/
│   └── templates/
├── references/
│   ├── lifecycle.md
│   ├── naming.md
│   ├── space-onboarding.md
│   └── workspace-types.md
└── scripts/
    ├── initialize-space-docs.ps1
    └── new-task-workspace.ps1
```

### `SKILL.md`

skill 的入口文件，包含触发条件、决策规则、workspace 类型选择、创建方式、生命周期、命名规则和边界原则。

### `scripts/new-task-workspace.ps1`

用于创建任务级 workspace 的 PowerShell 脚本。它会根据任务类型生成一致的目录结构和核心文件。

示例：

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File .\scripts\new-task-workspace.ps1 -Type research -Name "compare data sources" -Root ".\workspaces"
```

默认命名形式为：

```text
YYYY-MM-DD--short-task-name
```

### `scripts/initialize-space-docs.ps1`

用于初始化成熟工作区的空间级说明文件，例如：

- `SPACE.md`
- `registry/onboarding.md`
- `registry/current-state.md`
- `registry/maintenance.md`

这些文件帮助新的 LLM 会话快速知道：项目是什么、先读什么、当前状态是什么、哪些内容不能随意修改。

### `references/lifecycle.md`

定义任务 workspace 的生命周期：

1. Intake：记录目标、约束、输入和完成标准；
2. Context：收集真正影响任务的上下文；
3. Work：保存草稿、实验、日志和中间产物；
4. Handoff：维护可独立理解的交接记录；
5. Close：整理最终产物、验证记录和遗留风险。

### `references/space-onboarding.md`

说明如何让一个成熟 workspace 对新的 LLM 可理解。它强调默认阅读顺序应尽量短：

1. `SPACE.md`
2. `registry/current-state.md`

只有在任务需要时，才继续读取 conventions、inventory、backlog、handoff 或具体 skill 文件。

### `references/naming.md`

定义 workspace 命名规则、slug 规则和同名冲突处理策略。

## 使用示例

### 创建研究任务 workspace

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File .\scripts\new-task-workspace.ps1 -Type research -Name "literature review on ai agents" -Root ".\workspaces"
```

生成的目录适合保存资料来源、阅读笔记、分析矩阵和最终综述。

### 创建代码排查 workspace

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File .\scripts\new-task-workspace.ps1 -Type coding -Name "debug login timeout" -Root ".\workspaces"
```

生成的目录适合保存复现步骤、命令日志、截图、补丁说明和验证记录。

### 初始化一个成熟项目的 onboarding 文件

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File .\scripts\initialize-space-docs.ps1 -Root "."
```

这会为项目补充空间级说明文件，帮助后续 AI 会话快速理解项目结构。

## 推荐工作流

1. 判断任务是否需要 workspace。
2. 选择合适的类型：`research`、`coding`、`document`、`experiment`、`skill-development` 或 `general`。
3. 用脚本创建任务目录。
4. 先补充 `intake.md` 或同类入口文件，明确目标、输入和完成标准。
5. 在任务过程中把资料、日志、草稿和输出放到对应目录。
6. 如果任务可能继续，及时维护 `handoff.md`。
7. 任务结束时整理最终产物、验证记录和剩余风险。
8. 如果产出变成可复用能力，把它提升到正式的 `skills/` 或项目源目录，而不是长期留在任务 workspace 里。

## 边界原则

使用这个 skill 时需要注意：

- 不要把用户原始文件随意移动进 workspace，除非用户明确要求；
- 不要把最终可复用 skill 永久放在任务 workspace 中；
- 第三方下载、不可信输入和临时实验应留在任务 workspace 内；
- `registry/current-state.md` 和活跃任务的 `handoff.md` 可以频繁更新；
- `SPACE.md`、`registry/onboarding.md` 等低频说明文件只在结构或策略变化时更新。

## 适合谁

这个 skill 适合：

- 经常让 Codex / AI agent 处理多步骤任务的用户；
- 需要把研究、写作、代码、实验过程保留下来的用户；
- 希望新的 AI 会话能快速理解项目状态的用户；
- 正在建设个人 skill 库、研究库或长期工作区的用户。

## 安装方式

把本目录放到 Codex 的 skills 目录下，例如：

```text
C:\Users\<you>\.codex\skills\workspace
```

确保 `SKILL.md` 位于该目录根部。Codex 发现这个 skill 后，就可以在相关任务中按触发条件使用它。

## 一句话总结

`workspace` skill 是一个用于“把复杂任务先装进合适容器里”的工作区管理工具。它让 AI 辅助工作从临时对话变成可追踪、可交接、可维护的任务流程。

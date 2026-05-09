# Workspace Skill

## Overview

Workspace helps Codex keep substantial work in a clear task area before files, notes, logs, and outputs start to spread across a project. It gives each task a home, records the goal and current state, and leaves a short handoff path for the next agent or future session. It works best for research, coding, documents, experiments, and skill development where context matters as much as the final file.

## 用途

`workspace` 是一个给 Codex 和其他 AI 编程代理使用的工作区管理 skill。它会在任务变复杂之前，先给任务建立一个独立空间。

这个空间可以保存需求、资料、草稿、命令日志、验证记录和最终输出。后续会话只需要读少量入口文件，就能理解任务走到哪里。

## 适用场景

适合在这些情况下使用。

- 一个任务会产生多份文件
- 研究资料、过程笔记和最终输出需要分开保存
- 工作会跨多个回合继续
- 项目需要整理、归档、清理或交接
- 新的 LLM 会话需要快速理解项目状态
- 正在创建、修改、测试或安装 Codex skill

小型单文件任务可以直接处理。用户明确要求时，也可以单独创建 workspace。

## 工作方式

这个 skill 关注四件事。

- 给任务一个独立目录
- 把输入、过程、日志和输出放到合适位置
- 用简短文件记录当前状态和下一步
- 在任务结束时整理可复用成果

它的重点是可延续。一次会话需要延续时，下一次会话仍然能顺着 `handoff.md` 和状态文件继续。

## Workspace 类型

内置六类任务空间。

| 类型 | 适合的工作 | 常见内容 |
| --- | --- | --- |
| `skill-development` | 编写和测试 Codex skills | 需求、草稿、实现、测试记录、输出 |
| `research` | 资料研究和来源对比 | sources、notes、analysis、outputs |
| `coding` | 代码改动、排查和验证 | repo、notes、logs、artifacts、outputs |
| `document` | 文档、幻灯片、表格和 PDF 工作 | source、working、renders、review、final |
| `experiment` | 原型、评估、数据处理和模型测试 | data、notebooks、runs、results、logs |
| `general` | 混合型任务 | inbox、notes、working、outputs、logs |

详细结构见 `workspace-types.md`，文件在 `references` 目录。

## 仓库内容

主要文件如下。

```text
SKILL.md
README.md
agents
  openai.yaml
assets
  templates
    .gitkeep
references
  lifecycle.md
  naming.md
  space-onboarding.md
  workspace-types.md
scripts
  initialize-space-docs.ps1
  new-task-workspace.ps1
```

## 关键文件

### `SKILL.md`

skill 的入口文件。它描述触发条件、工作区类型、创建方式、生命周期、命名规则和边界原则。

### `new-task-workspace.ps1`

用于创建任务级 workspace。脚本会根据类型生成目录和核心文件。

示例

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File .\scripts\new-task-workspace.ps1 -Type research -Name "compare data sources" -Root ".\workspaces"
```

默认目录名使用日期和短任务名。

```text
YYYY-MM-DD--short-task-name
```

### `initialize-space-docs.ps1`

用于给一个项目建立入口说明文件。常见文件包括 `SPACE.md`、`onboarding.md`、`current-state.md` 和 `maintenance.md`，后三个放在 `registry` 目录。

这些文件让后续 AI 会话知道项目用途、阅读顺序、当前状态和维护规则。

### `lifecycle.md`

记录任务从开始到收尾的过程。

- Intake 记录目标、约束、输入和完成标准
- Context 收集影响任务的文件、链接和风险
- Work 保存草稿、实验、日志和中间产物
- Handoff 留下可独立理解的交接记录
- Close 整理最终产物、验证记录和剩余风险

### `space-onboarding.md`

说明成熟工作区如何服务新的 LLM 会话。默认阅读顺序很短。

1. `SPACE.md`
2. `current-state.md` in `registry`

需要继续任务时，再读相关的 conventions、inventory、backlog、handoff 或 skill 文件。

### `naming.md`

记录命名规则、slug 规则和同名任务的处理方式。

## 示例

创建研究任务 workspace。

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File .\scripts\new-task-workspace.ps1 -Type research -Name "literature review on ai agents" -Root ".\workspaces"
```

创建代码排查 workspace。

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File .\scripts\new-task-workspace.ps1 -Type coding -Name "debug login timeout" -Root ".\workspaces"
```

初始化项目入口说明文件。

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File .\scripts\initialize-space-docs.ps1 -Root "."
```

## 推荐流程

1. 判断任务规模和产物数量
2. 选择 workspace 类型
3. 运行脚本创建任务目录
4. 补充 `intake.md` 或同类入口文件
5. 把资料、草稿、日志和输出放到对应目录
6. 持续维护 `handoff.md`
7. 收尾时整理最终产物和验证记录
8. 将稳定可复用的成果提升到正式目录

## 使用习惯

- 原始文件以引用或副本方式进入任务空间
- 临时下载和实验材料留在任务 workspace 内
- `registry/current-state.md` 记录活跃状态
- 活跃任务用 `handoff.md` 保持可交接
- `SPACE.md` 和 onboarding 文件只在结构变化时更新

## 安装

把本目录放到 Codex 的 skills 目录下。

```text
C:\Users\<you>\.codex\skills\workspace
```

确认 `SKILL.md` 位于目录根部。Codex 发现这个 skill 后，就可以在相关任务中调用它。

## 简短总结

`workspace` 给复杂任务一个稳定容器。它把过程材料和最终成果分开，让 AI 辅助工作更容易继续、交接和维护。

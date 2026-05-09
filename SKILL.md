---
name: workspace
description: Create and manage focused task workspaces and workspace-level onboarding files before starting substantial work. Use when a user asks to organize a workspace, start a new project/task, separate research or implementation artifacts, prepare a skill-development area, maintain SPACE.md/current-state/handoff files, help a new LLM understand a mature workspace, manage task lifecycle files, prevent context/file clutter, or choose a workspace structure for coding, research, document, experiment, general, or skill-development work.
---

# Workspace

Use this skill to create a scoped working area before a task produces multiple files, notes, outputs, sources, or iterations.

Also use it to maintain the small set of orientation files that let a new LLM understand a mature workspace without reading every file. Keep the default orientation path short and expand only when the task requires it.

## Decision

Create a task workspace when the task has any of these signs:

- Multiple artifacts will be created or revised.
- Research notes, source material, and final output should stay separate.
- The task may span multiple turns or need handoff notes.
- The user asks to organize, structure, scaffold, isolate, archive, or clean up work.
- The user asks whether a new LLM can understand the workspace or how to preserve workspace context.
- A new skill is being drafted, tested, or installed.

For tiny one-file edits, answer or edit directly unless the user explicitly asks for a workspace.

## Workspace Types

Choose one type:

- `skill-development`: Creating, revising, testing, or packaging Codex skills.
- `research`: Web/local research with sources, notes, synthesis, and outputs.
- `coding`: Code changes, experiments, bug investigation, tests, and artifacts.
- `document`: Document drafting, redlining, rendering, review, and final exports.
- `experiment`: Exploratory prototypes, datasets, runs, results, and logs.
- `general`: Mixed work that does not fit a more specific type.

Read `references/workspace-types.md` when type selection is uncertain or the user asks for a custom structure.

## Creation

Prefer the bundled script for consistent scaffolding:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File <skill-dir>\scripts\new-task-workspace.ps1 -Type <type> -Name "<task name>" -Root "<workspace-root>"
```

Default root selection:

1. Use a user-specified root when provided.
2. Use an existing `workspaces/` or `tasks/` directory in the current project when present.
3. Otherwise create under `workspaces/` in the current project.

After creation, update the generated `intake.md` and `plan.md` with task-specific context before starting substantial work.

## Space Onboarding

Mature workspaces need durable orientation files, but most of them should be low-churn. Create them when the workspace is new. After that, update high-frequency files only when task state changes, and update low-frequency files only when structure or policy changes.

Prefer the bundled script:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File <skill-dir>\scripts\initialize-space-docs.ps1 -Root "<workspace-root>"
```

Expected space-level files:

- `SPACE.md`: root entrypoint and reading order.
- `registry/onboarding.md`: startup instructions for a new LLM.
- `registry/current-state.md`: active state, installed skills, open tasks, and cautions.
- `registry/maintenance.md`: rules for keeping inventory, backlog, handoff, and state files current.

Default new-agent reading path:

1. `SPACE.md`
2. `registry/current-state.md`

Read `registry/conventions.md`, `registry/inventory.md`, task handoff files, or skill files only when relevant to the user's request.

Read `references/space-onboarding.md` before creating custom onboarding structures.

## Lifecycle

Follow the lifecycle in order:

1. Intake: record objective, constraints, inputs, and expected outputs.
2. Context: collect relevant files, links, sources, assumptions, and risks.
3. Work: keep drafts, logs, generated artifacts, and final outputs in their assigned folders.
4. Handoff: maintain `handoff.md` when work may continue later.
5. Close: summarize outputs, verification, unresolved risks, and archive or sync final artifacts.
6. State update: update `registry/current-state.md` only when task status, installed skills, active priorities, or important workspace assumptions change.

Read `references/lifecycle.md` for closure and cleanup rules.

## Naming

Use date-prefixed slugs by default: `YYYY-MM-DD--short-task-name`.

Keep slugs lowercase, short, and stable. Read `references/naming.md` for collision handling, custom names, and folder hygiene.

## Boundaries

- Keep task-local temporary files inside the task workspace.
- Do not move user files into the workspace unless requested; copy or reference them.
- Do not put finished reusable skills directly in a task workspace. Promote them into the main `skills/` source area after validation.
- Keep third-party downloads and untrusted inputs isolated under the task workspace.
- When a workspace becomes generally reusable, extract the repeatable process into a new skill.

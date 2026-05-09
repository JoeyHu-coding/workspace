# Workspace Lifecycle

## Intake

Record:

- Objective
- Requested output
- Constraints
- Relevant files or links
- Assumptions
- Definition of done

Keep intake factual. Do not mix it with solution reasoning.

## Context

Collect only context that materially affects the task:

- Source file paths
- External links and citations
- Prior decisions
- Known risks
- Tooling or environment constraints

Prefer links and paths over copying large content.

## Work

Use task folders consistently:

- Put raw inputs in `inbox/`, `source/`, or `sources/`.
- Put experiments and drafts in `working/`, `draft/`, `analysis/`, or `runs/`.
- Put durable outputs in `outputs/`, `final/`, or `results/`.
- Put retained command output in `logs/`.

Do not store secrets in task files.

## Handoff

Maintain `handoff.md` when the task may continue later. Include:

- Current status
- Important decisions
- Files changed or created
- Commands already run
- What remains
- Known risks or blockers

For long-running work, update `handoff.md` during the task whenever the next agent would otherwise need hidden conversation context.

## Close

Before closing:

1. Move final artifacts to the appropriate final/output folder.
2. Record verification performed.
3. Delete obvious scratch files created only for testing, after confirming they are inside the task workspace.
4. Archive paused or completed work if the user asks for cleanup.
5. Extract reusable procedures into a skill or update an existing skill when the process is likely to repeat.
6. Update `registry/current-state.md` only if the task changed workspace status, installed skills, active priorities, or important cautions.

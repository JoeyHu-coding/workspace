# Space Onboarding

Use this reference when a workspace must be understandable to a new LLM conversation.

## Purpose

A mature workspace needs an orientation layer. The goal is not to explain every file. The goal is to provide a stable map that tells a new agent what to read first, what is authoritative, and how to continue safely.

Keep this layer low-maintenance. Only `registry/current-state.md` and active task `handoff.md` are expected to change often.

## Required Files

### SPACE.md

Root-level entrypoint. Keep it short and durable.

Include:

- Workspace purpose
- Reading order for new agents
- Top-level directory map
- Operating principles
- Links to registry files
- Rule for creating task workspaces

### registry/onboarding.md

Startup checklist for a new LLM.

Include:

- First files to read
- How to identify active work
- Where to find skill inventory
- When to use `workspace`
- What not to modify without a task reason

### registry/current-state.md

Live status snapshot.

Include:

- Last updated date
- Active focus
- Installed or ready skills
- Open tasks
- Recent decisions
- Cautions and known gaps

Update this file whenever task state, installed skills, workspace conventions, or active priorities change.

### registry/maintenance.md

Maintenance rules.

Include:

- When to update each registry file
- How to close a task workspace
- How to promote drafts into durable areas
- How to sync installed skills
- How to keep handoff notes useful

## Reading Order for New LLMs

Use this default minimal order:

1. `SPACE.md`
2. `registry/current-state.md`

Then expand only as needed:

- Read `registry/conventions.md` when structure or operating rules are unclear.
- Read `registry/inventory.md` for skill status.
- Read `registry/backlog.md` for planned skill ideas.
- Read relevant `workspaces/<task>/workspace.md` and `handoff.md` when continuing active task work.
- Read relevant `skills/<skill-name>/SKILL.md` when creating or modifying a skill.

Do not read all workspace files by default. Expand only along the path relevant to the current request.

## Maintenance Frequency

High-frequency files:

- `registry/current-state.md`
- Active task `handoff.md`

Medium-frequency files:

- `registry/inventory.md`
- `registry/backlog.md`

Low-frequency files:

- `SPACE.md`
- `registry/onboarding.md`
- `registry/conventions.md`
- `registry/maintenance.md`

Do not update low-frequency files for routine task progress.

## Update Triggers

Update `registry/current-state.md` when:

- A skill is created, installed, archived, or materially changed.
- A task becomes active, blocked, paused, or complete.
- A new active priority or important caution appears.

Update low-frequency orientation files only when:

- A top-level directory is added, removed, or repurposed.
- The default reading order changes.
- Maintenance policy changes.
- A reusable practice is discovered.

## Handoff Standard

Each task workspace should contain a `handoff.md` that can stand alone.

Minimum content:

- Current status
- Important decisions
- Files created or changed
- Commands already run
- Remaining work
- Risks or blockers

Keep it current during the task, not only at the end.

param(
    [string]$Root = (Get-Location).Path,
    [switch]$Force
)

$ErrorActionPreference = "Stop"

function Write-TextFile {
    param(
        [string]$Path,
        [string]$Content
    )

    if ((Test-Path -LiteralPath $Path) -and -not $Force) {
        Write-Host "Exists: $Path"
        return
    }

    $parent = Split-Path -Parent $Path
    if (-not [string]::IsNullOrWhiteSpace($parent)) {
        New-Item -ItemType Directory -Force -Path $parent | Out-Null
    }

    Set-Content -LiteralPath $Path -Value $Content -Encoding UTF8
    Write-Host "Wrote: $Path"
}

$resolvedRoot = (Resolve-Path -LiteralPath $Root).Path
$registry = Join-Path $resolvedRoot "registry"
New-Item -ItemType Directory -Force -Path $registry | Out-Null

$today = Get-Date -Format "yyyy-MM-dd"

$space = @'
# Skill Workspace

This workspace is the source area for organizing existing Codex skills, drafting new skills, maintaining templates, and preparing task-specific working areas.

## New Agent Reading Order

1. Read this file.
2. Read `registry/current-state.md`.

Then read only what the task needs:

- `registry/conventions.md` when structure or operating rules are unclear.
- `registry/inventory.md` for skill status.
- `workspaces/<task>/workspace.md` and `workspaces/<task>/handoff.md` when continuing active task work.
- `skills/<skill-name>/SKILL.md` when creating or modifying a skill.

Do not scan every file by default. Follow the task path.

## Top-Level Map

- `skills/`: Source-of-truth skill folders.
- `drafts/`: Early ideas and rough material.
- `templates/`: Copyable templates for new skills or workspace patterns.
- `scripts/`: Workspace-level helper scripts.
- `registry/`: Inventory, conventions, state, backlog, onboarding, and maintenance notes.
- `workspaces/`: Task-specific workspaces created for substantial work.
- `archive/`: Retired or paused material.

## Operating Rule

Use `workspace` before starting work that will create multiple files, sources, drafts, logs, or outputs.

Keep durable reusable outputs in the top-level source areas. Keep task-local scratch work inside `workspaces/`.

## Maintenance Rule

Keep routine updates focused on `registry/current-state.md` and active task `handoff.md`. Update low-frequency orientation files only when structure, reading order, or workspace policy changes.
'@

$onboarding = @'
# Onboarding

Use this file to orient a new LLM conversation.

## Startup Checklist

1. Read `SPACE.md`.
2. Read `registry/current-state.md`.
3. Read `registry/conventions.md` only when structure or operating rules are unclear.
4. Read `registry/inventory.md` only for skill status questions.
5. If continuing active work, read the relevant task `workspace.md`, `plan.md`, and `handoff.md`.

## How to Work Here

- Treat this directory as the source-of-truth workspace for skill design and maintenance.
- Use `skills/` for complete or near-complete skill folders.
- Use `drafts/` for unstructured ideas.
- Use `workspaces/` for task-local files and handoff context.
- Use `registry/` for the workspace map and operational state.

## When to Use workspace

Use it when a task needs multiple files, staged outputs, research notes, logs, or handoff notes. Also use it when the user asks to organize, isolate, archive, or continue work.

## Avoid

- Do not move user files without a clear task reason.
- Do not treat task workspaces as final skill installation locations.
- Do not rely on hidden conversation history when `handoff.md` should be updated.
- Do not update low-frequency orientation files for routine task progress.
'@

$currentState = @'
# Current State

Last updated: __TODAY__

## Active Focus

- Build and maintain this workspace as the source area for Codex skills.
- Keep workspace organization explicit enough that a new LLM can continue without hidden context.

## Installed Skills

- `workspace`: installed. Creates task workspaces and maintains workspace onboarding/state files.

## Open Tasks

- Refine `workspace` through real use.
- Create new skills from repeated workflows as they emerge.

## Recent Decisions

- Use this OneDrive workspace as source-of-truth.
- Use `C:\Users\49492\.codex\skills` as the runtime install area.
- Maintain `SPACE.md`, `registry/onboarding.md`, `registry/current-state.md`, and `registry/maintenance.md` for new-agent orientation.
- Keep default new-agent onboarding minimal: read `SPACE.md`, then `registry/current-state.md`, then expand only along the current task path.
- Treat `registry/current-state.md` and active task `handoff.md` as high-frequency maintenance files; update other orientation files only when structure or policy changes.

## Cautions

- Keep third-party skill content isolated until reviewed.
- Update this file when skill status, active tasks, active priorities, or important cautions change.
'@
$currentState = $currentState.Replace("__TODAY__", $today)

$maintenance = @'
# Maintenance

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

## Update Rules

Update `registry/current-state.md` when:

- A skill is created, installed, archived, or materially changed.
- A task becomes active, blocked, paused, or complete.
- Active priorities or important cautions change.

Update `registry/inventory.md` when:

- A skill changes status.
- A skill is synced to or removed from the runtime install area.

Update `registry/backlog.md` when:

- A new skill idea appears.
- A backlog idea becomes a real task or is no longer relevant.

Update task `handoff.md` when:

- Work spans multiple turns.
- Important decisions are made.
- Commands have been run and should not be repeated blindly.
- The next agent needs to know remaining work or risks.

Update low-frequency orientation files only when:

- A top-level directory changes purpose.
- The default reading order changes.
- Maintenance policy changes.
- A new agent would otherwise need hidden conversation context to understand the workspace map.

## Closing a Task Workspace

1. Move final artifacts to the right final/output folder.
2. Record verification in the task workspace.
3. Update `handoff.md`.
4. Update `registry/current-state.md` only if workspace state changed.
5. Promote reusable outputs into `skills/`, `templates/`, `registry/`, or `scripts/`.

## Skill Sync

Use the workspace sync script after a skill is ready:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File .\scripts\sync-to-codex-skills.ps1 -Name <skill-name>
```

Then update `registry/inventory.md`.
'@

Write-TextFile -Path (Join-Path $resolvedRoot "SPACE.md") -Content $space
Write-TextFile -Path (Join-Path $registry "onboarding.md") -Content $onboarding
Write-TextFile -Path (Join-Path $registry "current-state.md") -Content $currentState
Write-TextFile -Path (Join-Path $registry "maintenance.md") -Content $maintenance

Write-Host "Space docs initialized under $resolvedRoot"

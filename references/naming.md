# Naming Rules

## Default Format

Use:

```text
YYYY-MM-DD--short-task-name
```

Example:

```text
2026-04-27--create-workspace-skill
```

## Slugs

Slug rules:

- Lowercase letters, digits, and hyphens.
- Replace spaces and punctuation with hyphens.
- Collapse repeated hyphens.
- Trim leading and trailing hyphens.
- Keep names short enough to scan.

## Collision Handling

If a workspace already exists:

1. Reuse it when it is clearly the same task and the user wants continuation.
2. Create a suffixed folder when the task is distinct: `-2`, `-3`, etc.
3. Do not overwrite an existing workspace unless the user explicitly asks for replacement.

## Scope

Names should describe the task outcome, not the tool used.

Prefer:

- `2026-04-27--create-workspace-skill`
- `2026-04-27--compare-research-sources`

Avoid:

- `2026-04-27--stuff`
- `2026-04-27--codex-work`

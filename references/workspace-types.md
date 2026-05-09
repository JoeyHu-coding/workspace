# Workspace Types

Use this reference when selecting or customizing a task workspace structure.

## skill-development

Use for creating, revising, or testing Codex skills.

Folders:

- `intake/`: raw user examples, trigger phrases, requirements.
- `draft/`: rough skill text, notes, and design alternatives.
- `implementation/`: files being prepared before promotion to `skills/<skill-name>/`.
- `tests/`: smoke-test prompts, validation logs, and forward-test notes.
- `outputs/`: final summaries or exported artifacts.

Core files:

- `intake.md`
- `plan.md`
- `context.md`
- `decisions.md`
- `handoff.md`

Promotion rule: final skill folders belong in the workspace source `skills/` directory, not inside the task workspace.

## research

Use for web research, local document review, source comparison, and synthesis.

Folders:

- `sources/`: downloaded or copied source material.
- `notes/`: reading notes and extracted facts.
- `analysis/`: comparisons, outlines, matrices, and reasoning artifacts.
- `outputs/`: final reports, summaries, or recommendations.

Core files:

- `sources.md`
- `claims.md`
- `synthesis.md`
- `handoff.md`

Rule: keep source attribution separate from conclusions.

## coding

Use for implementation work that benefits from notes, logs, repros, or generated artifacts.

Folders:

- `repo/`: optional cloned or copied repo material when isolation is needed.
- `notes/`: investigation notes and design decisions.
- `logs/`: command outputs worth retaining.
- `artifacts/`: screenshots, build outputs, generated examples.
- `outputs/`: final patches, summaries, or release notes.

Core files:

- `intake.md`
- `plan.md`
- `context.md`
- `verification.md`
- `handoff.md`

Rule: keep actual code edits in the target repo unless the task explicitly asks for a sandbox copy.

## document

Use for DOCX, slide, spreadsheet, PDF, or structured writing tasks.

Folders:

- `source/`: original files.
- `working/`: editable intermediate files.
- `renders/`: rendered previews, screenshots, or exported pages.
- `review/`: comments, redlines, QA notes.
- `final/`: final deliverables.

Core files:

- `intake.md`
- `style-notes.md`
- `review-checklist.md`
- `handoff.md`

Rule: preserve originals. Work from copies unless the user explicitly asks to edit the source file directly.

## experiment

Use for prototypes, evaluations, model tests, data processing, and exploratory runs.

Folders:

- `data/`: input datasets or sample fixtures.
- `notebooks/`: notebooks or exploratory scripts.
- `runs/`: run-specific outputs.
- `results/`: summarized metrics and selected outputs.
- `logs/`: command logs and environment notes.

Core files:

- `hypothesis.md`
- `plan.md`
- `run-log.md`
- `results.md`
- `handoff.md`

Rule: make runs reproducible enough that the next agent can understand what changed.

## general

Use for mixed or ambiguous work.

Folders:

- `inbox/`: raw inputs.
- `notes/`: working notes.
- `working/`: drafts and intermediate artifacts.
- `outputs/`: final deliverables.
- `logs/`: retained command or process logs.

Core files:

- `intake.md`
- `plan.md`
- `context.md`
- `handoff.md`

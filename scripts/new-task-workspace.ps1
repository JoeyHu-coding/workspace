param(
    [Parameter(Mandatory = $true)]
    [ValidateSet("skill-development", "research", "coding", "document", "experiment", "general")]
    [string]$Type,

    [Parameter(Mandatory = $true)]
    [string]$Name,

    [string]$Root,

    [switch]$NoDatePrefix,

    [switch]$Force
)

$ErrorActionPreference = "Stop"

function New-Slug {
    param([string]$Value)

    $slug = $Value.ToLowerInvariant()
    $slug = [regex]::Replace($slug, "[^a-z0-9]+", "-")
    $slug = [regex]::Replace($slug, "-+", "-")
    $slug = $slug.Trim("-")

    if ([string]::IsNullOrWhiteSpace($slug)) {
        return "task"
    }

    return $slug
}

function Write-TextFile {
    param(
        [string]$Path,
        [string]$Content
    )

    if ((Test-Path -LiteralPath $Path) -and -not $Force) {
        return
    }

    Set-Content -LiteralPath $Path -Value $Content -Encoding UTF8
}

if ([string]::IsNullOrWhiteSpace($Root)) {
    $current = (Get-Location).Path
    if (Test-Path -LiteralPath (Join-Path $current "workspaces")) {
        $Root = Join-Path $current "workspaces"
    } elseif (Test-Path -LiteralPath (Join-Path $current "tasks")) {
        $Root = Join-Path $current "tasks"
    } else {
        $Root = Join-Path $current "workspaces"
    }
}

$slug = New-Slug $Name
$prefix = if ($NoDatePrefix) { "" } else { "$(Get-Date -Format 'yyyy-MM-dd')--" }
$workspaceName = "$prefix$slug"
$workspacePath = Join-Path $Root $workspaceName

if ((Test-Path -LiteralPath $workspacePath) -and -not $Force) {
    throw "Workspace already exists: $workspacePath. Use -Force to fill missing files without overwriting existing files."
}

New-Item -ItemType Directory -Force -Path $workspacePath | Out-Null

$commonFiles = @{
    "intake.md" = @"
# Intake

Objective:

Requested output:

Constraints:

Inputs:

Definition of done:
"@
    "plan.md" = @"
# Plan

Status: draft

Steps:

- [ ] Confirm scope
- [ ] Gather context
- [ ] Do the work
- [ ] Verify output
- [ ] Close or hand off
"@
    "context.md" = @"
# Context

Relevant paths:

Links and sources:

Assumptions:

Risks:
"@
    "decisions.md" = @"
# Decisions

Record durable decisions here.
"@
    "handoff.md" = @"
# Handoff

Current status:

Files created or changed:

Commands run:

Remaining work:

Risks or blockers:
"@
}

$typeFolders = @{
    "skill-development" = @("intake", "draft", "implementation", "tests", "outputs", "logs")
    "research" = @("sources", "notes", "analysis", "outputs", "logs")
    "coding" = @("repo", "notes", "logs", "artifacts", "outputs")
    "document" = @("source", "working", "renders", "review", "final", "logs")
    "experiment" = @("data", "notebooks", "runs", "results", "logs")
    "general" = @("inbox", "notes", "working", "outputs", "logs")
}

$typeFiles = @{
    "research" = @{
        "sources.md" = "# Sources`n`nTrack source links, local paths, dates accessed, and notes.`n"
        "claims.md" = "# Claims`n`nSeparate sourced claims from interpretation.`n"
        "synthesis.md" = "# Synthesis`n`n"
    }
    "coding" = @{
        "verification.md" = "# Verification`n`nCommands run:`n`nResults:`n`nRemaining risk:`n"
    }
    "document" = @{
        "style-notes.md" = "# Style Notes`n`n"
        "review-checklist.md" = "# Review Checklist`n`n- [ ] Content complete`n- [ ] Formatting checked`n- [ ] Final output verified`n"
    }
    "experiment" = @{
        "hypothesis.md" = "# Hypothesis`n`n"
        "run-log.md" = "# Run Log`n`n"
        "results.md" = "# Results`n`n"
    }
}

foreach ($folder in $typeFolders[$Type]) {
    New-Item -ItemType Directory -Force -Path (Join-Path $workspacePath $folder) | Out-Null
}

foreach ($entry in $commonFiles.GetEnumerator()) {
    Write-TextFile -Path (Join-Path $workspacePath $entry.Key) -Content $entry.Value
}

if ($typeFiles.ContainsKey($Type)) {
    foreach ($entry in $typeFiles[$Type].GetEnumerator()) {
        Write-TextFile -Path (Join-Path $workspacePath $entry.Key) -Content $entry.Value
    }
}

$manifest = @"
# Workspace Manifest

Name: $Name
Slug: $workspaceName
Type: $Type
Created: $(Get-Date -Format s)

Root: $Root
"@

Write-TextFile -Path (Join-Path $workspacePath "workspace.md") -Content $manifest

Write-Host $workspacePath

param(
    [ValidateSet("codex", "claude", "agents", "project")]
    [string]$Agent = "codex",

    [string]$ProjectPath = "."
)

$ErrorActionPreference = "Stop"

$repoRoot = Resolve-Path -LiteralPath (Join-Path $PSScriptRoot "..")
$source = Join-Path $repoRoot "skills\cabbage-reader"

if (-not (Test-Path -LiteralPath (Join-Path $source "SKILL.md"))) {
    throw "Cannot find source skill at $source"
}

switch ($Agent) {
    "codex" {
        $targetRoot = Join-Path $HOME ".codex\skills"
    }
    "claude" {
        $targetRoot = Join-Path $HOME ".claude\skills"
    }
    "agents" {
        $targetRoot = Join-Path $HOME ".config\agents\skills"
    }
    "project" {
        $resolvedProject = Resolve-Path -LiteralPath $ProjectPath
        $targetRoot = Join-Path $resolvedProject ".agents\skills"
    }
}

$target = Join-Path $targetRoot "cabbage-reader"
New-Item -ItemType Directory -Force -Path $targetRoot | Out-Null

if (Test-Path -LiteralPath $target) {
    Remove-Item -LiteralPath $target -Recurse -Force
}

Copy-Item -LiteralPath $source -Destination $targetRoot -Recurse

Write-Host "Installed cabbage-reader to $target"

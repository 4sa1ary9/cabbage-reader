param(
    [string]$SkillPath = "$PSScriptRoot\..\skills\cabbage-reader"
)

$ErrorActionPreference = "Stop"

$resolvedSkillPath = Resolve-Path -LiteralPath $SkillPath
$skillFile = Join-Path $resolvedSkillPath "SKILL.md"
$evalFile = Join-Path $resolvedSkillPath "evals\evals.json"
$figureReference = Join-Path $resolvedSkillPath "references\figure_extraction.md"

if (-not (Test-Path -LiteralPath $skillFile)) {
    throw "SKILL.md not found at $skillFile"
}

$content = Get-Content -Raw -LiteralPath $skillFile
$match = [regex]::Match($content, "^---\r?\n(?<fm>.*?)\r?\n---", "Singleline")
if (-not $match.Success) {
    throw "Invalid or missing YAML frontmatter"
}

$frontmatter = $match.Groups["fm"].Value
$fields = @{}
foreach ($line in ($frontmatter -split "\r?\n")) {
    if ($line -match "^(?<key>[A-Za-z-]+):\s*(?<value>.*)$") {
        $fields[$Matches.key] = $Matches.value.Trim()
    }
}

$allowed = @("name", "description", "license", "allowed-tools", "metadata", "compatibility")
$unexpected = $fields.Keys | Where-Object { $_ -notin $allowed }
if ($unexpected) {
    throw "Unexpected frontmatter keys: $($unexpected -join ', ')"
}

if (-not $fields.ContainsKey("name")) {
    throw "Missing required frontmatter field: name"
}
if ($fields["name"] -ne "cabbage-reader") {
    throw "Expected name 'cabbage-reader', got '$($fields["name"])'"
}
if ($fields["name"] -notmatch "^[a-z0-9-]+$") {
    throw "Skill name must be kebab-case"
}

if (-not $fields.ContainsKey("description") -or [string]::IsNullOrWhiteSpace($fields["description"])) {
    throw "Missing required frontmatter field: description"
}
if ($fields["description"].Length -gt 1024) {
    throw "Description is too long: $($fields["description"].Length)"
}
if ($fields["description"] -match "[<>]") {
    throw "Description cannot contain angle brackets"
}

if ($fields.ContainsKey("compatibility") -and $fields["compatibility"].Length -gt 500) {
    throw "Compatibility is too long: $($fields["compatibility"].Length)"
}

if (-not (Test-Path -LiteralPath $evalFile)) {
    throw "Missing evals/evals.json"
}
$evals = Get-Content -Raw -LiteralPath $evalFile | ConvertFrom-Json
if ($evals.skill_name -ne "cabbage-reader") {
    throw "evals.json skill_name mismatch"
}
if (-not $evals.evals -or $evals.evals.Count -lt 1) {
    throw "evals.json must include at least one eval"
}

if (-not (Test-Path -LiteralPath $figureReference)) {
    throw "Missing references/figure_extraction.md"
}

Write-Host "cabbage-reader validation passed"
Write-Host "Skill path: $resolvedSkillPath"
Write-Host "Eval count: $($evals.evals.Count)"

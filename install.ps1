param(
  [string]$TargetRoot = (Get-Location).Path,
  [switch]$Force,
  [switch]$SkipCodexUpper,
  [switch]$SkipClaude
)

$ErrorActionPreference = "Stop"

function Copy-DirContents {
  param(
    [string]$Source,
    [string]$Destination
  )

  if (!(Test-Path -LiteralPath $Source)) {
    throw "Source not found: $Source"
  }

  New-Item -ItemType Directory -Force -Path $Destination | Out-Null
  Copy-Item -Path (Join-Path $Source "*") -Destination $Destination -Recurse -Force
}

$KitRoot = Split-Path -Parent $MyInvocation.MyCommand.Path
$SquadSource = Join-Path $KitRoot "spr-brand-plan"
$CommandSource = Join-Path $KitRoot "commands\spr-brand-plan"
$SkillsSource = Join-Path $KitRoot "skills"

if (!(Test-Path -LiteralPath $SquadSource)) {
  throw "Missing squad source: $SquadSource"
}

if (!(Test-Path -LiteralPath $CommandSource)) {
  throw "Missing command source: $CommandSource"
}

if (!(Test-Path -LiteralPath $TargetRoot)) {
  New-Item -ItemType Directory -Force -Path $TargetRoot | Out-Null
}

$TargetRoot = (Resolve-Path -LiteralPath $TargetRoot).Path
$SquadDest = Join-Path $TargetRoot "squads\spr-brand-plan"

if ((Test-Path -LiteralPath $SquadDest) -and !$Force) {
  throw "Squad already exists at $SquadDest. Re-run with -Force to merge/overwrite files."
}

New-Item -ItemType Directory -Force -Path (Join-Path $TargetRoot "squads") | Out-Null
Copy-DirContents -Source $SquadSource -Destination $SquadDest

$codexLowerDest = Join-Path $TargetRoot ".codex\commands\spr-brand-plan"
Copy-DirContents -Source $CommandSource -Destination $codexLowerDest

if (Test-Path -LiteralPath $SkillsSource) {
  $skillsDest = Join-Path $TargetRoot ".codex\skills"
  New-Item -ItemType Directory -Force -Path $skillsDest | Out-Null
  Get-ChildItem -Path $SkillsSource -Directory | ForEach-Object {
    Copy-DirContents -Source $_.FullName -Destination (Join-Path $skillsDest $_.Name)
  }
}

if (!$SkipCodexUpper) {
  $codexUpperDest = Join-Path $TargetRoot ".Codex\commands\spr-brand-plan"
  Copy-DirContents -Source $CommandSource -Destination $codexUpperDest
}

if (!$SkipClaude) {
  $claudeDest = Join-Path $TargetRoot ".claude\commands\spr-brand-plan"
  Copy-DirContents -Source $CommandSource -Destination $claudeDest
}

$agentCount = (Get-ChildItem -Path (Join-Path $SquadDest "agents") -Filter "*.md" -File).Count

Write-Host ""
Write-Host "SPR Brand Plan installed"
Write-Host "Target: $TargetRoot"
Write-Host "Squad:  $SquadDest"
Write-Host "Agents: $agentCount"
Write-Host ""
Write-Host "Codex commands:"
Write-Host "  /spr-brand-plan/help"
Write-Host "  /spr-brand-plan/run {brief}"
Write-Host "  /spr-brand-plan/export byron-sharp"
Write-Host "  /spr-brand-plan/agents/brand-plan-chief"
Write-Host ""
Write-Host "Codex skills:"
Write-Host "  `$spr-brand-plan"
Write-Host "  `$spr-brand-plan-byron-sharp"
Write-Host "  `$spr-brand-plan-mark-ritson"
Write-Host ""
Write-Host "See COMMANDS.md for the full list."

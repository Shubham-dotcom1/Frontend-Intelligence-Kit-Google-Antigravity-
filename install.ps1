$ErrorActionPreference = "Stop"

$ScriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$GeminiRoot = Join-Path $env:USERPROFILE ".gemini"
$SkillsDest = Join-Path $GeminiRoot "config\skills"
$AgentsDest = Join-Path $GeminiRoot "AGENTS.md"
$SourceSkills = Join-Path $ScriptDir "skills"
$SourceAgents = Join-Path $ScriptDir "rules\AGENTS.md"

New-Item -ItemType Directory -Force -Path $SkillsDest | Out-Null

Get-ChildItem -Path $SourceSkills -Directory | ForEach-Object {
    $Target = Join-Path $SkillsDest $_.Name
    if (Test-Path $Target) {
        Remove-Item -Recurse -Force $Target
    }
    Copy-Item -Recurse -Force $_.FullName $Target
    Write-Host "Installed skill: $($_.Name) -> $Target"
}

if (-not (Test-Path $AgentsDest)) {
    Copy-Item -Force $SourceAgents $AgentsDest
    Write-Host "Installed global rules: $AgentsDest"
} else {
    $Existing = Get-Content -Raw -Encoding UTF8 $AgentsDest
    if ($Existing -match "Global Frontend Intelligence Rules") {
        Write-Host "Global Frontend Intelligence Rules already present in $AgentsDest (skipped)."
    } else {
        $Addition = Get-Content -Raw -Encoding UTF8 $SourceAgents
        Add-Content -Path $AgentsDest -Value "`r`n`r`n$Addition" -Encoding UTF8
        Write-Host "Appended Global Frontend Intelligence Rules to existing $AgentsDest"
    }
}

Write-Host "`nDone! Start a new Antigravity conversation to activate the skills."

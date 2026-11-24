# Install Copilot instructions, agents, prompts, and official .NET skills into a project.
#
# Usage: .\scripts\install-skills.ps1 -Project C:\src\MyApp [-Plugins dotnet,dotnet-data]
param(
    [Parameter(Mandatory = $true)][string]$Project,
    [string[]]$Plugins = @('dotnet', 'dotnet-aspnetcore', 'dotnet-data', 'dotnet-test')
)

$ErrorActionPreference = 'Stop'
$Root = Split-Path -Parent $PSScriptRoot
$PluginsDir = Join-Path $Root 'official/dotnet-skills/plugins'

if (-not (Test-Path $Project -PathType Container)) {
    throw "Not a directory: $Project"
}

$Gh = Join-Path $Project '.github'
foreach ($sub in 'agents', 'instructions', 'prompts', 'skills') {
    New-Item -ItemType Directory -Force -Path (Join-Path $Gh $sub) | Out-Null
}

$instr = Join-Path $Gh 'copilot-instructions.md'
if (Test-Path $instr) {
    Write-Host 'Keeping existing .github/copilot-instructions.md'
} else {
    Copy-Item (Join-Path $Root '.github/copilot-instructions.md') $instr
    Write-Host 'Installed .github/copilot-instructions.md'
}

foreach ($sub in 'agents', 'instructions', 'prompts') {
    Get-ChildItem (Join-Path $Root ".github/$sub") -Filter *.md | ForEach-Object {
        $dest = Join-Path $Gh "$sub/$($_.Name)"
        if (-not (Test-Path $dest)) { Copy-Item $_.FullName $dest }
    }
}

$count = 0
foreach ($plugin in $Plugins) {
    $skillsDir = Join-Path $PluginsDir "$plugin/skills"
    if (-not (Test-Path $skillsDir)) {
        Write-Warning "Skipping unknown plugin: $plugin"
        continue
    }
    Get-ChildItem $skillsDir -Directory | ForEach-Object {
        $dest = Join-Path $Gh "skills/$($_.Name)"
        if (Test-Path $dest) { Remove-Item $dest -Recurse -Force }
        Copy-Item $_.FullName $dest -Recurse
        $count++
    }
}

Write-Host "Installed $count skills into $Gh/skills"

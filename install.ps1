# Ralph Skills Installer for Windows
# Usage: .\install.ps1 -ProjectPath "C:\path\to\your\project"

param(
    [Parameter(Mandatory=$true)]
    [string]$ProjectPath
)

$ScriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path

# Validate project path
if (-not (Test-Path $ProjectPath)) {
    Write-Error "Project path does not exist: $ProjectPath"
    exit 1
}

# Create .claude directories if they don't exist
$ClaudeDir = Join-Path $ProjectPath ".claude"
$CommandsDir = Join-Path $ClaudeDir "commands"
$ExternalSkillsDir = Join-Path $ClaudeDir "external-skills\vega"

Write-Host "Creating directories..." -ForegroundColor Cyan

New-Item -ItemType Directory -Force -Path $CommandsDir | Out-Null
New-Item -ItemType Directory -Force -Path $ExternalSkillsDir | Out-Null

# Copy command files
Write-Host "Copying command files..." -ForegroundColor Cyan
Copy-Item -Path "$ScriptDir\commands\*" -Destination $CommandsDir -Force

# Copy external skill files
Write-Host "Copying external skill files..." -ForegroundColor Cyan
Copy-Item -Path "$ScriptDir\external-skills\vega\*" -Destination $ExternalSkillsDir -Force

# Handle skills.json
$TargetSkillsJson = Join-Path $ClaudeDir "skills.json"

if (Test-Path $TargetSkillsJson) {
    Write-Host "skills.json already exists. Backing up to skills.json.bak" -ForegroundColor Yellow
    Copy-Item -Path $TargetSkillsJson -Destination "$TargetSkillsJson.bak" -Force
    Write-Host "You may need to manually merge the Ralph skills into your existing skills.json" -ForegroundColor Yellow
} else {
    Copy-Item -Path "$ScriptDir\skills.json" -Destination $TargetSkillsJson -Force
}

Write-Host ""
Write-Host "Ralph Skills installed successfully!" -ForegroundColor Green
Write-Host ""
Write-Host "Installed to: $ClaudeDir" -ForegroundColor White
Write-Host ""
Write-Host "Next steps:" -ForegroundColor Cyan
Write-Host "  1. Restart Claude Code to load new skills"
Write-Host "  2. Verify with: /ralph --help"
Write-Host "  3. List skills with: /skill list"
Write-Host ""

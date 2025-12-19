<#
.SYNOPSIS
    Renames the template project to a new name.

.DESCRIPTION
    This script renames the Vue + Go Fiber template project by updating:
    - Package names in package.json
    - Go module names
    - Docker container names
    - Environment variables
    - README references

.PARAMETER NewName
    The new project name (e.g., "my-awesome-app")

.PARAMETER GoModule
    The new Go module path (e.g., "github.com/username/my-awesome-app")

.EXAMPLE
    .\rename.ps1 -NewName "my-project" -GoModule "github.com/myuser/my-project"

.NOTES
    Run this script from the project root directory.
#>

param(
    [Parameter(Mandatory=$true)]
    [string]$NewName,
    
    [Parameter(Mandatory=$false)]
    [string]$GoModule = "github.com/example/$NewName"
)

# Colors for output
function Write-ColorOutput($ForegroundColor, $Message) {
    $fc = $host.UI.RawUI.ForegroundColor
    $host.UI.RawUI.ForegroundColor = $ForegroundColor
    Write-Output $Message
    $host.UI.RawUI.ForegroundColor = $fc
}

function Write-Success($Message) { Write-ColorOutput Green "✓ $Message" }
function Write-Info($Message) { Write-ColorOutput Cyan "→ $Message" }
function Write-Warning($Message) { Write-ColorOutput Yellow "⚠ $Message" }
function Write-Error($Message) { Write-ColorOutput Red "✗ $Message" }

$OldName = "template-vue"
$OldGoModule = "github.com/example/template-vue"
$ProjectRoot = Split-Path -Parent $PSScriptRoot

Write-Host ""
Write-Host "╔══════════════════════════════════════════════════════════════╗" -ForegroundColor Cyan
Write-Host "║           Vue + Go Fiber Template Renamer                    ║" -ForegroundColor Cyan
Write-Host "╚══════════════════════════════════════════════════════════════╝" -ForegroundColor Cyan
Write-Host ""
Write-Info "Project Root: $ProjectRoot"
Write-Info "Renaming from: $OldName -> $NewName"
Write-Info "Go Module: $OldGoModule -> $GoModule"
Write-Host ""

# Validate inputs
if ($NewName -match '[^\w\-]') {
    Write-Error "Project name should only contain alphanumeric characters and hyphens"
    exit 1
}

# Change to project root
Push-Location $ProjectRoot

try {
    # ===========================================
    # Update package.json
    # ===========================================
    Write-Info "Updating frontend/package.json..."
    $packageJsonPath = "frontend/package.json"
    if (Test-Path $packageJsonPath) {
        $content = Get-Content $packageJsonPath -Raw
        $content = $content -replace "`"name`": `"$OldName`"", "`"name`": `"$NewName`""
        Set-Content $packageJsonPath $content -NoNewline
        Write-Success "Updated package.json"
    } else {
        Write-Warning "package.json not found"
    }

    # ===========================================
    # Update Go module
    # ===========================================
    Write-Info "Updating backend/go.mod..."
    $goModPath = "backend/go.mod"
    if (Test-Path $goModPath) {
        $content = Get-Content $goModPath -Raw
        $content = $content -replace [regex]::Escape($OldGoModule), $GoModule
        Set-Content $goModPath $content -NoNewline
        Write-Success "Updated go.mod"
    } else {
        Write-Warning "go.mod not found"
    }

    # ===========================================
    # Update Go imports
    # ===========================================
    Write-Info "Updating Go imports..."
    $goFiles = Get-ChildItem -Path "backend" -Filter "*.go" -Recurse
    foreach ($file in $goFiles) {
        $content = Get-Content $file.FullName -Raw
        if ($content -match [regex]::Escape($OldGoModule)) {
            $content = $content -replace [regex]::Escape($OldGoModule), $GoModule
            Set-Content $file.FullName $content -NoNewline
            Write-Success "Updated $($file.Name)"
        }
    }

    # ===========================================
    # Update docker-compose.yml
    # ===========================================
    Write-Info "Updating docker-compose.yml..."
    $composeFiles = @("docker-compose.yml", "docker-compose.dev.yml")
    foreach ($composeFile in $composeFiles) {
        if (Test-Path $composeFile) {
            $content = Get-Content $composeFile -Raw
            $content = $content -replace $OldName, $NewName
            Set-Content $composeFile $content -NoNewline
            Write-Success "Updated $composeFile"
        }
    }

    # ===========================================
    # Update .env.example
    # ===========================================
    Write-Info "Updating .env.example..."
    $envPath = ".env.example"
    if (Test-Path $envPath) {
        $content = Get-Content $envPath -Raw
        $content = $content -replace $OldName, $NewName
        $content = $content -replace "template_vue", ($NewName -replace '-', '_')
        Set-Content $envPath $content -NoNewline
        Write-Success "Updated .env.example"
    }

    # ===========================================
    # Update README.md
    # ===========================================
    Write-Info "Updating README.md..."
    $readmePath = "README.md"
    if (Test-Path $readmePath) {
        $content = Get-Content $readmePath -Raw
        $content = $content -replace $OldName, $NewName
        $content = $content -replace "template_vue", ($NewName -replace '-', '_')
        Set-Content $readmePath $content -NoNewline
        Write-Success "Updated README.md"
    }

    # ===========================================
    # Update index.html title
    # ===========================================
    Write-Info "Updating frontend/index.html..."
    $indexPath = "frontend/index.html"
    if (Test-Path $indexPath) {
        $content = Get-Content $indexPath -Raw
        $content = $content -replace "<title>.*</title>", "<title>$NewName</title>"
        Set-Content $indexPath $content -NoNewline
        Write-Success "Updated index.html"
    }

    # ===========================================
    # Clean up and reinitialize
    # ===========================================
    Write-Host ""
    Write-Info "Cleaning up..."
    
    # Remove node_modules if exists
    if (Test-Path "frontend/node_modules") {
        Write-Info "Removing frontend/node_modules..."
        Remove-Item -Recurse -Force "frontend/node_modules"
    }

    # Remove .git if exists
    if (Test-Path ".git") {
        Write-Info "Removing existing .git directory..."
        Remove-Item -Recurse -Force ".git"
    }

    Write-Host ""
    Write-Host "╔══════════════════════════════════════════════════════════════╗" -ForegroundColor Green
    Write-Host "║                    Rename Complete!                          ║" -ForegroundColor Green
    Write-Host "╚══════════════════════════════════════════════════════════════╝" -ForegroundColor Green
    Write-Host ""
    Write-Success "Project has been renamed to: $NewName"
    Write-Host ""
    Write-Host "Next steps:" -ForegroundColor Yellow
    Write-Host "  1. cd frontend && npm install" -ForegroundColor White
    Write-Host "  2. cd backend && go mod tidy" -ForegroundColor White
    Write-Host "  3. git init && git add . && git commit -m 'Initial commit'" -ForegroundColor White
    Write-Host "  4. docker-compose up -d" -ForegroundColor White
    Write-Host ""

} catch {
    Write-Error "An error occurred: $_"
    exit 1
} finally {
    Pop-Location
}

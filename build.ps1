<#
.SYNOPSIS
Build script for Rounds Workshop Mod

.DESCRIPTION
This script builds the mod in Release mode and creates a Thunderstore-ready package.

.PREREQUISITES
- .NET SDK 6.0+
- ROUNDS installed with BepInEx and dependencies
- RoundsGamePath environment variable set to ROUNDS install directory

.EXAMPLE
.\build.ps1
.\build.ps1 -CreatePackage
.\build.ps1 -RoundsPath "C:\Games\ROUNDS"
#>

param(
    [switch]$CreatePackage,
    [string]$RoundsPath = $env:RoundsGamePath,
    [string]$Configuration = "Release"
)

$ErrorActionPreference = "Stop"

Write-Host "=== Rounds Workshop Mod Build Script ===" -ForegroundColor Cyan

# Find project file
$projectFile = "Source/RoundsWorkshopMod.csproj"
if (-not (Test-Path $projectFile)) {
    Write-Error "Project file not found: $projectFile"
    exit 1
}

# Determine ROUNDS path
if (-not $RoundsPath) {
    # Try common locations
    $commonPaths = @(
        "C:\Program Files (x86)\Steam\steamapps\common\ROUNDS",
        "C:\Program Files\Steam\steamapps\common\ROUNDS",
        "$env:ProgramFiles(x86)\Steam\steamapps\common\ROUNDS",
        "$env:ProgramFiles\Steam\steamapps\common\ROUNDS"
    )

    foreach ($path in $commonPaths) {
        if (Test-Path "$path\ROUNDS.exe") {
            $RoundsPath = $path
            Write-Host "Found ROUNDS at: $RoundsPath" -ForegroundColor Green
            break
        }
    }

    if (-not $RoundsPath) {
        Write-Error "ROUNDS path not found. Set RoundsGamePath environment variable or use -RoundsPath parameter."
        exit 1
    }
}

if (-not (Test-Path "$RoundsPath\ROUNDS.exe")) {
    Write-Error "ROUNDS.exe not found at: $RoundsPath"
    exit 1
}

# Verify dependencies exist
$deps = @(
    "$RoundsPath\BepInEx\core\BepInEx.dll",
    "$RoundsPath\BepInEx\core\BepInEx.Harmony.dll",
    "$RoundsPath\ROUNDS_Data\Managed\UnityEngine.CoreModule.dll",
    "$RoundsPath\ROUNDS_Data\Managed\UnityEngine.UI.dll",
    "$RoundsPath\ROUNDS_Data\Managed\Assembly-CSharp.dll",
    "$RoundsPath\BepInEx\plugins\UnboundLib.dll",
    "$RoundsPath\ROUNDS_Data\Managed\Steamworks.NET.dll"
)

$missingDeps = @()
foreach ($dep in $deps) {
    if (-not (Test-Path $dep)) {
        $missingDeps += $dep
    }
}

if ($missingDeps.Count -gt 0) {
    Write-Warning "Some dependencies not found (build may fail):"
    $missingDeps | ForEach-Object { Write-Warning "  $_" }
}

# Build the project
Write-Host "Building project in $Configuration mode..." -ForegroundColor Yellow
$buildArgs = @(
    "build",
    $projectFile,
    "-c", $Configuration,
    "-p:RoundsGamePath=$RoundsPath",
    "--no-restore"
)

$buildResult = dotnet $buildArgs
if ($LASTEXITCODE -ne 0) {
    Write-Error "Build failed!"
    exit 1
}

Write-Host "Build successful!" -ForegroundColor Green

# Find output DLL
$outputDll = "Build/$Configuration/RoundsWorkshopMod.dll"
if (-not (Test-Path $outputDll)) {
    Write-Error "Output DLL not found at: $outputDll"
    exit 1
}

Write-Host "Output: $outputDll" -ForegroundColor Green

# Create Thunderstore package if requested
if ($CreatePackage) {
    Write-Host "Creating Thunderstore package..." -ForegroundColor Yellow

    $packageDir = "Package"
    if (Test-Path $packageDir) {
        Remove-Item $packageDir -Recurse -Force
    }
    New-Item -ItemType Directory -Path $packageDir | Out-Null
    New-Item -ItemType Directory -Path "$packageDir/plugins" | Out-Null

    # Copy files
    Copy-Item $outputDll -Destination "$packageDir/plugins/RoundsWorkshopMod.dll"
    Copy-Item "manifest.json" -Destination "$packageDir/manifest.json"
    Copy-Item "icon.png" -Destination "$packageDir/icon.png"
    Copy-Item "README.md" -Destination "$packageDir/README.md"
    if (Test-Path "CHANGELOG.md") {
        Copy-Item "CHANGELOG.md" -Destination "$packageDir/CHANGELOG.md"
    }
    if (Test-Path "LICENSE") {
        Copy-Item "LICENSE" -Destination "$packageDir/LICENSE"
    }

    # Create zip
    $version = (Get-Content manifest.json | ConvertFrom-Json).version_number
    $zipName = "RoundsWorkshopMod-$version.zip"

    if (Test-Path $zipName) {
        Remove-Item $zipName
    }

    Compress-Archive -Path "$packageDir/*" -DestinationPath $zipName -Force

    Write-Host "Package created: $zipName" -ForegroundColor Green
    Write-Host "Package contents:" -ForegroundColor Cyan
    Get-ChildItem "$packageDir" -Recurse | ForEach-Object { Write-Host "  $($_.FullName.Substring($packageDir.Length + 1))" }

    # Cleanup
    Remove-Item $packageDir -Recurse -Force
}

Write-Host "=== Build Complete ===" -ForegroundColor Cyan
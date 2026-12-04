[CmdletBinding()]
param(
    [Parameter(Mandatory = $true, Position = 0)]
    [string]$Source,

    [switch]$Run,

    [switch]$DebugBuild
)

$ErrorActionPreference = "Stop"

if (-not (Test-Path -LiteralPath $Source -PathType Leaf)) {
    throw "Source file not found: $Source"
}

$sourcePath = (Resolve-Path -LiteralPath $Source).Path
if ([System.IO.Path]::GetExtension($sourcePath) -ne ".cpp") {
    throw "Expected a .cpp source file: $sourcePath"
}

$compilerPath = "C:\msys64\ucrt64\bin\g++.exe"
if (-not (Test-Path -LiteralPath $compilerPath -PathType Leaf)) {
    $compiler = Get-Command g++ -CommandType Application -ErrorAction SilentlyContinue
    if ($null -eq $compiler) {
        throw "g++ was not found. Install GCC with MSYS2 or add g++ to PATH."
    }
    $compilerPath = $compiler.Source
}

$compilerVersion = (& $compilerPath -dumpfullversion).Trim()
if ($LASTEXITCODE -ne 0) {
    throw "Could not determine the g++ version."
}

$versionMatch = [regex]::Match($compilerVersion, '^(\d+)')
if (-not $versionMatch.Success -or [int]$versionMatch.Groups[1].Value -lt 10) {
    throw "GNU++20 requires GCC 10 or newer; found GCC $compilerVersion."
}

$sourceDirectory = Split-Path -Parent $sourcePath
$outputDirectory = Join-Path $sourceDirectory ".build"
New-Item -ItemType Directory -Path $outputDirectory -Force | Out-Null

$sourceName = [System.IO.Path]::GetFileNameWithoutExtension($sourcePath)
$outputName = if ($DebugBuild) { "$sourceName.debug.exe" } else { "$sourceName.exe" }
$outputPath = Join-Path $outputDirectory $outputName

$arguments = @(
    "-std=gnu++20",
    "-Wall",
    "-Wextra",
    "-Wshadow",
    "-Wconversion",
    "-pipe"
)

if ($DebugBuild) {
    $arguments += @("-O0", "-g3", "-D_GLIBCXX_ASSERTIONS")
} else {
    $arguments += "-O2"
}

$arguments += @($sourcePath, "-o", $outputPath)
& $compilerPath @arguments
if ($LASTEXITCODE -ne 0) {
    exit $LASTEXITCODE
}

Write-Host "Built: $outputPath"

if ($Run) {
    Push-Location $sourceDirectory
    try {
        & $outputPath
        $programExitCode = $LASTEXITCODE
    } finally {
        Pop-Location
    }
    exit $programExitCode
}

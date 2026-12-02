$ErrorActionPreference = "Stop"

$sourceFiles = Get-ChildItem -Path (Join-Path $PSScriptRoot "src") -Recurse -Filter "*.java" |
    ForEach-Object { $_.FullName }

if (-not $sourceFiles) {
    throw "No Java source files found under src/"
}

$buildDir = Join-Path $PSScriptRoot "build"
New-Item -ItemType Directory -Force -Path $buildDir | Out-Null

Push-Location $PSScriptRoot
try {
    & javac --release 17 -d $buildDir $sourceFiles
    if ($LASTEXITCODE -ne 0) {
        exit $LASTEXITCODE
    }

    & java -cp $buildDir en16931.AllTests
    if ($LASTEXITCODE -ne 0) {
        exit $LASTEXITCODE
    }
}
finally {
    Pop-Location
}

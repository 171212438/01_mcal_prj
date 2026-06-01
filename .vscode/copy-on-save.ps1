param(
    [Parameter(Mandatory = $true)]
    [string]$FilePath
)

$ErrorActionPreference = 'Stop'

$srcRoot = 'D:\Workspace\FlagChip\00_Workspace\01_mcal_prj'
$dstRoot = '\\192.168.10.1\WinShare\00_Workspace\01_mcal_prj'

$srcRootFull = [System.IO.Path]::GetFullPath($srcRoot).TrimEnd('\')
$srcFileFull = [System.IO.Path]::GetFullPath($FilePath)

$prefix = $srcRootFull + '\'

$isInSourceRoot = $srcFileFull.StartsWith(
    $prefix,
    [System.StringComparison]::OrdinalIgnoreCase
)

if (-not $isInSourceRoot) {
    Write-Host "Skip: outside source root: $srcFileFull"
    exit 0
}

$relPath = $srcFileFull.Substring($prefix.Length)

if ($relPath -match '^(?:\.vscode|\.git)\\') {
    Write-Host "Skip: internal file: $relPath"
    exit 0
}

$dstFile = Join-Path -Path $dstRoot -ChildPath $relPath
$dstDir = Split-Path -Path $dstFile -Parent

New-Item -ItemType Directory -Force -Path $dstDir | Out-Null

Copy-Item -LiteralPath $srcFileFull -Destination $dstFile -Force

Write-Host "Copied:"
Write-Host "  SRC: $srcFileFull"
Write-Host "  DST: $dstFile"
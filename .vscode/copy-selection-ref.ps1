param(
    [Parameter(Mandatory = $true)]
    [string]$RelativeFile,

    [Parameter(Mandatory = $true)]
    [string]$LineNumber,

    [Parameter(Mandatory = $false)]
    [string]$SelectedText = ""
)

$normalizedPath = $RelativeFile -replace '/', '\'
$normalizedSelection = ($SelectedText -replace '\r?\n', ' ').Trim()
$result = "$normalizedPath line $LineNumber $normalizedSelection"

Set-Clipboard -Value $result
Write-Host "Copied: $result"

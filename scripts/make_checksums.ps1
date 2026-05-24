$ProjectRoot = Split-Path -Parent (Split-Path -Parent $MyInvocation.MyCommand.Path)

$ArtifactsDir = Join-Path $ProjectRoot "artifacts"
$ChecksumsDir = Join-Path $ProjectRoot "checksums"
$OutputFile = Join-Path $ChecksumsDir "SHA256SUMS"

if (!(Test-Path $ArtifactsDir)) {
    Write-Host "[ERROR] artifacts folder not found"
    exit 1
}

New-Item -ItemType Directory -Path $ChecksumsDir -Force | Out-Null

$Files = Get-ChildItem $ArtifactsDir -File | Sort-Object Name

if ($Files.Count -eq 0) {
    Write-Host "[WARNING] No files found in artifacts folder"
    "# No artifacts yet" | Set-Content -Encoding ASCII $OutputFile
    exit 0
}

$Lines = foreach ($File in $Files) {
    $Hash = (Get-FileHash -Algorithm SHA256 -Path $File.FullName).Hash.ToLower()
    "$Hash  artifacts/$($File.Name)"
}

$Lines | Set-Content -Encoding ASCII $OutputFile

Write-Host "[OK] SHA256 checksums written to:"
Write-Host $OutputFile
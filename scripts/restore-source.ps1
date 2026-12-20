$ErrorActionPreference = 'Stop'
$Root = Split-Path -Parent $PSScriptRoot
$EncodedPath = Join-Path $Root 'releases/ColorTown-Source-1.2.0.tar.xz.b64'
$ArchivePath = Join-Path $env:TEMP 'ColorTown-Source-1.2.0.tar.xz'
$ExpectedSha256 = 'b09cda803a435d14396aa47c2d558ab67598fb6318833d960bf5b15a3362466d'

if (-not (Test-Path -LiteralPath $EncodedPath -PathType Leaf)) {
    throw "Source archive not found: $EncodedPath"
}

$Encoded = [System.IO.File]::ReadAllText($EncodedPath).Trim()
$Bytes = [System.Convert]::FromBase64String($Encoded)
[System.IO.File]::WriteAllBytes($ArchivePath, $Bytes)

$ActualSha256 = (Get-FileHash -LiteralPath $ArchivePath -Algorithm SHA256).Hash.ToLowerInvariant()
if ($ActualSha256 -ne $ExpectedSha256) {
    Remove-Item -LiteralPath $ArchivePath -Force -ErrorAction SilentlyContinue
    throw "Source archive SHA-256 verification failed."
}

tar -xJf $ArchivePath -C $Root
if ($LASTEXITCODE -ne 0) {
    throw "Source archive extraction failed with exit code $LASTEXITCODE"
}

Remove-Item -LiteralPath $ArchivePath -Force
Write-Host "ColorTown sources restored under $Root\android and $Root\pwa"

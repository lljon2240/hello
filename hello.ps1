
$ErrorActionPreference = "Stop"

# GitHub ZIP URL
$downloadUrl = "https://raw.githubusercontent.com/lljon2240/hello/main/MyApp.zip"

# TEMP paths
$tempFolder = "$env:TEMP\MyApp"
$tempZip = "$env:TEMP\MyApp.zip"

try {
    Write-Host "Downloading MyApp..." -ForegroundColor Cyan

    # Download using curl
    curl.exe -fL "$downloadUrl" -o "$tempZip"

    if ($LASTEXITCODE -ne 0) {
        throw "Download failed!"
    }

    Write-Host "Download completed!" -ForegroundColor Green

    # Validate ZIP
    Add-Type -AssemblyName System.IO.Compression.FileSystem

    $zip = [System.IO.Compression.ZipFile]::OpenRead($tempZip)
    $zip.Dispose()

    Write-Host "ZIP file is valid!" -ForegroundColor Green

    # Create extraction folder
    New-Item -ItemType Directory -Path $tempFolder -Force | Out-Null

    # Extract
    Expand-Archive -LiteralPath $tempZip -DestinationPath $tempFolder -Force -ErrorAction Stop

    Write-Host "Extraction completed!" -ForegroundColor Green
    Write-Host "Location: $tempFolder"

    # Delete ZIP
    Remove-Item $tempZip -Force
}
catch {
    Write-Host "ERROR: $($_.Exception.Message)" -ForegroundColor Red
}

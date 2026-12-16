
$ErrorActionPreference = "Stop"

# GitHub ZIP URL
$downloadUrl = "https://raw.githubusercontent.com/lljon2240/hello/main/MyApp.zip"

# TEMP paths
$tempFolder = "$env:TEMP\MyApp"
$tempZip = "$env:TEMP\MyApp.zip"

try {
    Write-Host "Downloading MyApp..." -ForegroundColor Cyan

    # Download
    Invoke-WebRequest -Uri $downloadUrl -OutFile $tempZip

    Write-Host "Download completed!"

    # Check file size
    if ((Get-Item $tempZip).Length -lt 22) {
        throw "Downloaded file is too small to be a valid ZIP."
    }

    # Validate ZIP signature
    $stream = [System.IO.File]::OpenRead($tempZip)
    try {
        $bytes = New-Object byte[] 4
        $null = $stream.Read($bytes, 0, 4)
    }
    finally {
        $stream.Dispose()
    }

    if ($bytes[0] -ne 80 -or $bytes[1] -ne 75) {
        throw "Downloaded file is not a ZIP archive. Check your GitHub URL."
    }

    # Create folder
    New-Item -ItemType Directory -Path $tempFolder -Force | Out-Null

    # Extract ZIP
    Expand-Archive -LiteralPath $tempZip -DestinationPath $tempFolder -Force -ErrorAction Stop

    Write-Host "Extraction completed successfully!" -ForegroundColor Green
    Write-Host "Location: $tempFolder"
}
catch {
    Write-Host "ERROR: $($_.Exception.Message)" -ForegroundColor Red
}

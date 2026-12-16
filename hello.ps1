
# GitHub direct download URL
$downloadUrl = "https://raw.githubusercontent.com/lljon2240/hello/main/MyApp.zip"

# Windows TEMP location
$tempFolder = "$env:TEMP\MyApp"
$tempZip = "$env:TEMP\MyApp.zip"

Write-Host "Downloading MyApp..." -ForegroundColor Cyan

try {
    # Create destination folder
    New-Item -ItemType Directory -Path $tempFolder -Force | Out-Null

    # Download ZIP
    Invoke-WebRequest -Uri $downloadUrl -OutFile $tempZip -ErrorAction Stop

    # Validate ZIP
    Add-Type -AssemblyName System.IO.Compression.FileSystem

    $zip = [System.IO.Compression.ZipFile]::OpenRead($tempZip)
    $zip.Dispose()

    Write-Host "Download successful!" -ForegroundColor Green

    # Extract ZIP
    Expand-Archive -Path $tempZip -DestinationPath $tempFolder -Force

    Write-Host "Extraction completed!" -ForegroundColor Green
    Write-Host "Location: $tempFolder"

    # Delete ZIP
    Remove-Item $tempZip -Force
}
catch {
    Write-Host "Installation failed: $($_.Exception.Message)" -ForegroundColor Red
}

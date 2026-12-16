# ZIP download URL (GitHub or any direct download URL)
$downloadUrl = "https://github.com/lljon2240/hello/blob/main/MyApp.zip"

# Windows TEMP location
$tempFolder = "$env:TEMP\MyApp"
$tempZip = "$env:TEMP\MyApp.zip"

Write-Host "Downloading MyApp..." -ForegroundColor Cyan

# Create destination folder
New-Item -ItemType Directory -Path $tempFolder -Force | Out-Null

# Download ZIP
Invoke-WebRequest -Uri $downloadUrl -OutFile $tempZip

Write-Host "Download completed!" -ForegroundColor Green

# Extract ZIP
Expand-Archive -Path $tempZip -DestinationPath $tempFolder -Force

Write-Host "Extraction completed!" -ForegroundColor Green

Write-Host "Location: $tempFolder"

# Optional: Delete downloaded ZIP
Remove-Item $tempZip -Force

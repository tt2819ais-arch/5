$ProgressPreference = 'SilentlyContinue'
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12

$url = "https://github.com/adoptium/temurin17-binaries/releases/download/jdk-17.0.11%2B9/OpenJDK17U-jdk_x64_windows_hotspot_17.0.11_9.zip"
$output = "C:\Users\accso\Desktop\jdk17.zip"

Write-Host "Downloading JDK 17..."
try {
    Invoke-WebRequest -Uri $url -OutFile $output -UseBasicParsing
    Write-Host "Download complete!"
    Write-Host "Extracting..."
    Expand-Archive -Path $output -DestinationPath "C:\Program Files\Java\" -Force
    Write-Host "JDK 17 installed to C:\Program Files\Java\"
} catch {
    Write-Host "Error: $_"
}

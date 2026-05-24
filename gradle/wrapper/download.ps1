$ProgressPreference = 'SilentlyContinue'
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12

$url = "https://services.gradle.org/distributions/gradle-8.4-bin.zip"
$output = "gradle-8.4-bin.zip"

Write-Host "Downloading Gradle 8.4..."
try {
    Invoke-WebRequest -Uri $url -OutFile $output -UseBasicParsing
    Write-Host "Download complete! Size: $((Get-Item $output).Length / 1MB) MB"
} catch {
    Write-Host "Error: $_"
}

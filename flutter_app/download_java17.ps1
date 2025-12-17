# Quick Java 17 download script for Windows
$java17Path = "$env:USERPROFILE\java17"
$zipPath = "$env:TEMP\openjdk-17_windows-x64.zip"
$url = "https://download.java.net/java/GA/jdk17.0.2/dfd4a8d0985749f896bed50d7138ee7f/8/GPL/openjdk-17.0.2_windows-x64_bin.zip"

Write-Host "Downloading Java 17..."
try {
    Invoke-WebRequest -Uri $url -OutFile $zipPath -UseBasicParsing
    Write-Host "Extracting Java 17..."
    Expand-Archive -Path $zipPath -DestinationPath $java17Path -Force
    $extracted = Get-ChildItem $java17Path -Directory | Where-Object { $_.Name -like "jdk*" } | Select-Object -First 1
    if ($extracted) {
        $finalPath = Join-Path $java17Path $extracted.Name
        Write-Host "Java 17 extracted to: $finalPath"
        Write-Host "Set JAVA_HOME to: $finalPath"
        $env:JAVA_HOME = $finalPath
        [Environment]::SetEnvironmentVariable("JAVA_HOME", $finalPath, "User")
    }
} catch {
    Write-Host "Error: $_"
    Write-Host "Please download Java 17 manually from: https://adoptium.net/temurin/releases/?version=17"
}


$ErrorActionPreference = 'Stop'

$projectRoot = Split-Path -Parent $PSScriptRoot
$tomcatHome = 'C:\Program Files\Apache Software Foundation\Tomcat 10.1'
$pomPath = Join-Path $projectRoot 'pom.xml'
$warPath = Join-Path $projectRoot 'target\ServletDemo-1.0-SNAPSHOT.war'
$tomcatBin = Join-Path $tomcatHome 'bin'
$catalinaBat = Join-Path $tomcatBin 'catalina.bat'
$webapps = Join-Path $tomcatHome 'webapps'
$deployedWar = Join-Path $webapps 'ServletDemo-1.0-SNAPSHOT.war'
$stagedWar = "$deployedWar.deploying"
# Open the application's welcome page so its Login, Logout, and Profile links
# are used instead of opening the older /demo servlet directly.
$applicationUrl = 'http://localhost:8080/ServletDemo-1.0-SNAPSHOT/'

if (-not (Get-Command mvn -ErrorAction SilentlyContinue)) {
    throw 'Maven was not found. Install Maven and add mvn to PATH.'
}
if (-not (Test-Path -LiteralPath $pomPath -PathType Leaf)) {
    throw "Maven project file not found: $pomPath. Open the ServletDemo project folder in VS Code."
}
if (-not (Test-Path -LiteralPath $catalinaBat -PathType Leaf)) {
    throw "Tomcat 10.1 was not found at '$tomcatHome'. Update the Tomcat path in .vscode\run-servlet.ps1."
}

if (-not $env:JAVA_HOME -and -not $env:JRE_HOME) {
    $env:JAVA_HOME = Get-Command java.exe -CommandType Application -ErrorAction Stop |
        ForEach-Object { Split-Path -Parent (Split-Path -Parent $_.Source) } |
        Where-Object { Test-Path -LiteralPath (Join-Path $_ 'bin\java.exe') -PathType Leaf } |
        Select-Object -First 1
    if (-not $env:JAVA_HOME) {
        throw 'A Java installation with bin\java.exe was not found on PATH. Set JAVA_HOME to your JDK folder.'
    }
}

$javaRuntimeHome = if ($env:JRE_HOME) { $env:JRE_HOME } else { $env:JAVA_HOME }
if (-not (Test-Path -LiteralPath (Join-Path $javaRuntimeHome 'bin\java.exe') -PathType Leaf)) {
    throw "Java was not found under '$javaRuntimeHome'. Set JAVA_HOME or JRE_HOME to a valid Java installation."
}

$env:CATALINA_HOME = $tomcatHome
$env:CATALINA_BASE = $tomcatHome

Push-Location $projectRoot
try {
    & mvn -f $pomPath clean package
    if ($LASTEXITCODE -ne 0) {
        throw "Maven build failed with exit code $LASTEXITCODE."
    }
}
finally {
    Pop-Location
}

if (-not (Test-Path -LiteralPath $warPath -PathType Leaf)) {
    throw "Maven reported success but the WAR file was not created: $warPath"
}

Copy-Item -LiteralPath $warPath -Destination $stagedWar -Force
Move-Item -LiteralPath $stagedWar -Destination $deployedWar -Force

$tomcatHomeFullPath = [System.IO.Path]::GetFullPath($tomcatHome).TrimEnd('\')
$tomcatProcess = Get-CimInstance Win32_Process | Where-Object {
    ($_.Name -eq 'java.exe' -and
        $_.CommandLine -and
        $_.CommandLine.IndexOf($tomcatHomeFullPath, [System.StringComparison]::OrdinalIgnoreCase) -ge 0 -and
        $_.CommandLine -match 'org\.apache\.catalina\.startup\.Bootstrap') -or
    ($_.Name -match '^tomcat\d*\.exe$' -and
        $_.ExecutablePath -and
        $_.ExecutablePath.StartsWith($tomcatBin, [System.StringComparison]::OrdinalIgnoreCase))
} | Select-Object -First 1

if (-not $tomcatProcess) {
    Push-Location $tomcatHome
    try {
        & $catalinaBat start
        if ($LASTEXITCODE -ne 0) {
            throw "Tomcat startup command failed with exit code $LASTEXITCODE."
        }
    }
    finally {
        Pop-Location
    }
}

$ready = $false
for ($attempt = 0; $attempt -lt 30; $attempt++) {
    $httpStatus = & curl.exe --silent --output NUL --write-out '%{http_code}' --max-time 2 $applicationUrl 2>$null
    if ($LASTEXITCODE -eq 0 -and $httpStatus -eq '200') {
        $ready = $true
        break
    }
    Start-Sleep -Seconds 2
}

if (-not $ready) {
    throw "Application did not respond at $applicationUrl. Check Tomcat logs in '$($tomcatHome)\logs' and confirm port 8080 is available."
}

Write-Output "Application is ready: $applicationUrl"
Start-Process $applicationUrl

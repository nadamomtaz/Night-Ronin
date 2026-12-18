$ErrorActionPreference = 'Stop'
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
$ProgressPreference = 'SilentlyContinue'
Set-Location $PSScriptRoot

try {
    Write-Host 'Looking up the latest DOSBox Staging release...'
    $r = Invoke-RestMethod -Uri 'https://api.github.com/repos/dosbox-staging/dosbox-staging/releases/latest' -Headers @{ 'User-Agent' = 'NightRonin-Setup' }
    $a = $r.assets | Where-Object { $_.name -match 'windows' -and $_.name -match 'x64' -and $_.name -match '\.zip$' } | Select-Object -First 1
    if (-not $a) {
        Write-Host 'Could not find a Windows x64 zip. Available files:'
        $r.assets | ForEach-Object { Write-Host ('  ' + $_.name) }
        throw 'No matching asset'
    }
    Write-Host ('Downloading ' + $a.name + ' ...')
    Invoke-WebRequest -Uri $a.browser_download_url -OutFile 'dosbox.zip' -Headers @{ 'User-Agent' = 'NightRonin-Setup' }

    if (Test-Path 'dosbox_tmp') { Remove-Item 'dosbox_tmp' -Recurse -Force }
    Expand-Archive -Path 'dosbox.zip' -DestinationPath 'dosbox_tmp' -Force

    # find the folder that actually contains dosbox.exe
    $exe = Get-ChildItem 'dosbox_tmp' -Recurse -Filter 'dosbox.exe' | Select-Object -First 1
    if (-not $exe) { throw 'dosbox.exe not found inside the zip' }
    New-Item -ItemType Directory -Force -Path 'DOSBox' | Out-Null
    Copy-Item -Path (Join-Path $exe.Directory.FullName '*') -Destination 'DOSBox' -Recurse -Force

    Remove-Item 'dosbox.zip' -Force
    Remove-Item 'dosbox_tmp' -Recurse -Force
    Write-Host ''
    Write-Host 'Done. Now run PLAY.bat'
}
catch {
    Write-Host ''
    Write-Host ('FAILED: ' + $_.Exception.Message) -ForegroundColor Red
    Write-Host 'Manual fix: download the Windows zip from https://dosbox-staging.github.io/downloads/'
    Write-Host 'and extract it so that dosbox.exe sits directly inside the DOSBox folder.'
}

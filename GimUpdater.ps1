# GimMods updater: downloads the newest GimMods from GitHub and installs it into this WoW folder.
# Your settings (WTF folder) and GimliChat voice folders are left alone.
$ErrorActionPreference = 'Stop'
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
$repo = 'Gimlidabest/GimMods'
$wow  = $env:GIM_WOW_DIR
if (-not $wow) { $wow = (Get-Location).Path }
Write-Host ''
Write-Host '  GimMods updater' -ForegroundColor Yellow
Write-Host ''
if (-not (Test-Path (Join-Path $wow 'Wow.exe'))) {
    Write-Host '  Put GimUpdater.bat in your World of Warcraft folder (next to Wow.exe) and run it from there.' -ForegroundColor Red
    return
}
if (Get-Process -Name 'Wow' -ErrorAction SilentlyContinue) {
    Write-Host '  WoW is running. Close the game first, then run the updater again.' -ForegroundColor Red
    return
}
$latest = (Invoke-WebRequest "https://raw.githubusercontent.com/$repo/main/version.txt" -UseBasicParsing).Content.Trim()
$verFile = Join-Path $wow 'GimMods_version.txt'
$have = if (Test-Path $verFile) { (Get-Content $verFile -Raw).Trim() } else { 'none' }
Write-Host "  Installed: $have    Newest: $latest"
if ($have -eq $latest) { Write-Host ''; Write-Host '  You already have the newest version.' -ForegroundColor Green; return }
$zip = Join-Path $env:TEMP 'GimMods_update.zip'
Write-Host '  Downloading...'
Invoke-WebRequest "https://github.com/$repo/raw/main/GimMods.zip" -OutFile $zip -UseBasicParsing
Write-Host '  Installing...'
Expand-Archive -Path $zip -DestinationPath $wow -Force
Remove-Item $zip -ErrorAction SilentlyContinue
Set-Content -Path $verFile -Value $latest
Write-Host ''
Write-Host "  Updated to GimMods $latest. Start WoW and you're done." -ForegroundColor Green

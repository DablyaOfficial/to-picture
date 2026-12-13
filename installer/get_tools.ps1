# Downloads yt-dlp and ffmpeg into a folder (default: installer\payload\bin) and checks their SHA-256
# against the lists published with the same releases. Used by .github/workflows/release.yml.
param([string]$Bin = "$PSScriptRoot\payload\bin")
$ErrorActionPreference = 'Stop'
$ProgressPreference = 'SilentlyContinue'
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12

function Get-Checked([string]$Base, [string]$Name, [string]$Sums, [string]$Dir) {
    $file = Join-Path $Dir $Name
    $list = Join-Path $Dir $Sums
    Invoke-WebRequest "$Base/$Sums" -OutFile $list -UseBasicParsing
    Invoke-WebRequest "$Base/$Name" -OutFile $file -UseBasicParsing
    $line = Get-Content $list | Where-Object { ($_ -split '\s+')[1] -eq $Name }
    if (-not $line) { throw "$Name is not listed in $Sums" }
    $want = ($line -split '\s+')[0]
    $got = (Get-FileHash $file -Algorithm SHA256).Hash
    if ($got -ne $want) { throw "SHA-256 of $Name does not match: $got, expected $want" }
    Write-Host "$Name  $got"
    $file
}

$tmp = Join-Path ([IO.Path]::GetTempPath()) ("topicture-tools-" + [Guid]::NewGuid())
New-Item -ItemType Directory $tmp | Out-Null
try {
    $ytdlp = Get-Checked 'https://github.com/yt-dlp/yt-dlp/releases/latest/download' 'yt-dlp.exe' 'SHA2-256SUMS' $tmp
    $zip = Get-Checked 'https://github.com/yt-dlp/FFmpeg-Builds/releases/download/latest' 'ffmpeg-master-latest-win64-gpl-shared.zip' 'checksums.sha256' $tmp
    Expand-Archive $zip "$tmp\ff"
    $ff = (Get-ChildItem "$tmp\ff" -Directory | Select-Object -First 1).FullName

    New-Item -ItemType Directory $Bin -Force | Out-Null
    # old ffmpeg libraries have other version numbers in their names and would stay next to the new ones
    Remove-Item "$Bin\*.dll" -Force
    Copy-Item $ytdlp, "$ff\bin\ffmpeg.exe", "$ff\bin\ffprobe.exe" $Bin -Force
    Copy-Item "$ff\bin\*.dll" $Bin -Force
    Copy-Item "$ff\LICENSE.txt" "$Bin\ffmpeg-LICENSE.txt" -Force
} finally {
    Remove-Item $tmp -Recurse -Force
}

$v = & "$Bin\yt-dlp.exe" --version
if ($LASTEXITCODE) { throw 'yt-dlp does not start' }
Write-Host "yt-dlp $v"
$v = (& "$Bin\ffmpeg.exe" -hide_banner -version)[0]
if ($LASTEXITCODE) { throw 'ffmpeg does not start' }
Write-Host $v

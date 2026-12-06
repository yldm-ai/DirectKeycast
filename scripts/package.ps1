param(
    [string]$BuildDirectory = 'build',
    [string]$Configuration = 'Release'
)
$ErrorActionPreference = 'Stop'
$root = Split-Path $PSScriptRoot -Parent
$exe = Join-Path $root "$BuildDirectory/bin/$Configuration/directkeycast.exe"
if (!(Test-Path -LiteralPath $exe)) { throw "Build the application first: $exe" }
$version = (Get-Item -LiteralPath $exe).VersionInfo.ProductVersion
if ($version -notmatch '^\d+\.\d+\.\d+$') { throw "Unexpected executable version: $version" }
$output = Join-Path $root "build/packages/$version"
$portable = Join-Path $output 'portable'
New-Item -ItemType Directory -Force "$portable/assets/config" | Out-Null
Copy-Item -LiteralPath $exe -Destination "$output/directkeycast.exe"
Copy-Item -LiteralPath $exe -Destination "$portable/directkeycast.exe"
Copy-Item -LiteralPath "$root/README.md","$root/LICENSE","$root/THIRD_PARTY_NOTICES.md" -Destination $portable
Copy-Item -LiteralPath "$root/assets/config/config.toml" -Destination "$portable/assets/config/config.toml"
$zip = Join-Path $output "DirectKeycast-$version-windows-x64.zip"
Compress-Archive -Path "$portable/*" -DestinationPath $zip -Force
$sums = foreach ($file in "$output/directkeycast.exe", $zip) {
    $hash = (Get-FileHash -LiteralPath $file -Algorithm SHA256).Hash.ToLowerInvariant()
    "$hash  $([IO.Path]::GetFileName($file))"
}
$sums | Set-Content -LiteralPath "$output/SHA256SUMS.txt" -Encoding ascii
Write-Output "Release assets: $output"

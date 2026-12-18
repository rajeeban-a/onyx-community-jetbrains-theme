# Packages the Onyx Community themes into a plugin JAR that can be installed via
# Settings | Plugins | (gear icon) | Install Plugin from Disk...
$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName System.IO.Compression
Add-Type -AssemblyName System.IO.Compression.FileSystem

$src = Join-Path $PSScriptRoot 'src'
$out = Join-Path $PSScriptRoot 'build'
$version = ([xml](Get-Content (Join-Path $src 'META-INF/plugin.xml') -Raw))."idea-plugin".version
$jar = Join-Path $out "onyx-community-theme-$version.jar"

if (Test-Path $out) { Remove-Item $out -Recurse -Force }
New-Item -ItemType Directory -Force -Path $out | Out-Null

# Validate theme files before packaging
foreach ($variant in 'dark', 'light') {
    Get-Content (Join-Path $src "themes/onyx_community_$variant.theme.json") -Raw | ConvertFrom-Json | Out-Null
    [xml](Get-Content (Join-Path $src "themes/onyx_community_$variant.xml") -Raw) | Out-Null
}
[xml](Get-Content (Join-Path $src 'META-INF/plugin.xml') -Raw) | Out-Null

$zip = [System.IO.Compression.ZipFile]::Open($jar, 'Create')
try {
    Get-ChildItem $src -Recurse -File | ForEach-Object {
        $entry = $_.FullName.Substring($src.Length + 1).Replace('\', '/')
        [System.IO.Compression.ZipFileExtensions]::CreateEntryFromFile($zip, $_.FullName, $entry) | Out-Null
    }
} finally {
    $zip.Dispose()
}

Copy-Item (Join-Path $src 'themes/onyx_community_dark.xml') (Join-Path $out 'Onyx Community Dark.icls') -Force
Copy-Item (Join-Path $src 'themes/onyx_community_light.xml') (Join-Path $out 'Onyx Community Light.icls') -Force
Write-Host "Built $jar"

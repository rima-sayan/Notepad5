<#
.SYNOPSIS
    Build a single-language Notepad5.exe with the resources of one locale
    compiled into the exe (no locale\...\Notepad5.dll needed next to it).

.DESCRIPTION
    The fork ships two flavours:
      * multi-language  : Notepad5.exe + locale\<lang>\Notepad5.dll (built by build_locale.bat)
      * single-language : one exe carrying the <lang> resources, NP2_ENABLE_APP_LOCALIZATION_DLL=0
    This script produces the second one: it swaps src\Notepad4.rc and
    matepath\src\matepath.rc for the localized copies, flips the localization
    flag, builds, copies the result to ..\bin\Release_x64_<lang> and restores
    the originals. Ctrl-C in the middle leaves the .orig backups next to the
    patched files (see the Restore block).

.EXAMPLE
    .\build_singlelang.ps1 zh-Hans
#>
param(
    [Parameter(Mandatory = $false)]
    [string]$Lang = 'zh-Hans'
)

$ErrorActionPreference = 'Stop'
Set-Location $PSScriptRoot
$root = Resolve-Path '..\..'
$locale = Join-Path $root "locale\$Lang"
if (-not (Test-Path $locale)) { throw "locale folder not found: $locale" }

$utf8NoBom = New-Object System.Text.UTF8Encoding($false)

function Get-Text([string]$path) {
    $bytes = [System.IO.File]::ReadAllBytes($path)
    if ($bytes.Length -ge 3 -and $bytes[0] -eq 0xEF -and $bytes[1] -eq 0xBB -and $bytes[2] -eq 0xBF) {
        return [System.Text.Encoding]::UTF8.GetString($bytes, 3, $bytes.Length - 3)
    }
    return [System.Text.Encoding]::UTF8.GetString($bytes)
}

function Save-Text([string]$path, [string]$text) {
    [System.IO.File]::WriteAllText($path, $text, $utf8NoBom)
}

$swap = @(
    @{ Target = '..\..\src\Notepad4.rc';               Source = "$locale\Notepad4.rc";   Prefixes = @(@('..\..\res\', '..\res\'), @('..\..\doc\', '..\doc\')) },
    @{ Target = '..\..\matepath\src\matepath.rc';      Source = "$locale\matepath.rc";   Prefixes = @(@('..\..\matepath\res\', '..\res\'), @('..\..\res\', '..\res\'), @('..\..\doc\', '..\doc\')) }
)
$configs = @('..\..\src\config.h', '..\..\matepath\src\config.h')

function Backup-And-Patch() {
    foreach ($s in $swap) {
        $t = Resolve-Path $s.Target
        Copy-Item $t "$t.orig" -Force
        $text = Get-Text (Resolve-Path $s.Source)
        # localized .rc includes "../../src/..." and uses "..\..\res\..."
        $text = $text.Replace('#include "../../src/', '#include "')
        $text = $text.Replace('#include "../../matepath/src/', '#include "')
        foreach ($p in $s.Prefixes) { $t2 = $text.Replace($p[0], $p[1]); $text = $t2 }
        Save-Text $t $text
    }
    foreach ($c in $configs) {
        $t = Resolve-Path $c
        Copy-Item $t "$t.orig" -Force
        $text = Get-Text $t
        $text = [regex]::Replace($text, '#define NP2_ENABLE_APP_LOCALIZATION_DLL\s+\d', '#define NP2_ENABLE_APP_LOCALIZATION_DLL 0')
        Save-Text $t $text
    }
}

function Restore {
    foreach ($s in $swap) {
        $t = "$(Resolve-Path $s.Target).orig"
        if (Test-Path $t) { Move-Item $t (Resolve-Path $s.Target) -Force }
    }
    foreach ($c in $configs) {
        $t = "$(Resolve-Path $c).orig"
        if (Test-Path $t) { Move-Item $t (Resolve-Path $c) -Force }
    }
}

try {
    Backup-And-Patch
    $obj = '..\bin\Release_x64\obj\Notepad5'
    foreach ($f in '..\..\src\Notepad4.rc', '..\..\matepath\src\matepath.rc') {
        $res = Join-Path $obj ((Split-Path $f -Leaf) -replace '\.rc$', '.res')
        if (Test-Path $res) { Remove-Item $res -Force }
    }
    Remove-Item '..\bin\Release_x64\Notepad5.exe' -Force -ErrorAction SilentlyContinue
    & mingw32-make TRIPLET=x86_64-w64-mingw32 LTO=1 -r -j8
    if ($LASTEXITCODE -ne 0) { throw "build failed: $LASTEXITCODE" }

    $out = "..\bin\Release_x64_$Lang"
    New-Item -ItemType Directory -Path $out -Force | Out-Null
    Copy-Item '..\bin\Release_x64\Notepad5.exe' $out -Force
    Copy-Item '..\bin\Release_x64\matepath.exe' $out -Force
    $exe = Get-Item "$out\Notepad5.exe"
    "{0} / {1:N0} bytes" -f $exe.FullName, $exe.Length
}
finally {
    Restore
    # The objects above were compiled with NP2_ENABLE_APP_LOCALIZATION_DLL=0 and the
    # localized .rc. This makefile does not track header/resource dependencies either, so
    # leaving them behind makes a later plain `mingw32-make` link a multi-language exe that
    # still has the locale loader compiled out (it then ignores locale\<lang>\Notepad5.dll
    # and every package looks English). Drop both objects and the exe every time.
    foreach ($f in '..\..\src\Notepad4.rc', '..\..\matepath\src\matepath.rc') {
        $res = Join-Path '..\bin\Release_x64\obj\Notepad5' ((Split-Path $f -Leaf) -replace '\.rc$', '.res')
        if (Test-Path $res) { Remove-Item $res -Force }
    }
    Get-ChildItem '..\bin\Release_x64\obj\Notepad5\*.obj' -ErrorAction SilentlyContinue | Remove-Item -Force
    Get-ChildItem '..\bin\Release_x64\obj\matepath\*.obj' -ErrorAction SilentlyContinue | Remove-Item -Force
    Remove-Item '..\bin\Release_x64\Notepad5.exe', '..\bin\Release_x64\matepath.exe' -Force -ErrorAction SilentlyContinue
}

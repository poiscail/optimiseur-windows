# Compile OptimiseurWindows.ps1 en OptimiseurWindows.exe (module PS2EXE requis :
#   Install-Module ps2exe -Scope CurrentUser)
Import-Module ps2exe -ErrorAction Stop
$src = Join-Path $PSScriptRoot 'OptimiseurWindows.ps1'
$out = Join-Path $PSScriptRoot 'OptimiseurWindows.exe'
Invoke-ps2exe -inputFile $src -outputFile $out -noConsole -requireAdmin -STA -x64 `
    -iconFile (Join-Path $PSScriptRoot 'icone.ico') -title 'Plume' -description 'Nettoyage et optimisation de Windows' -product 'Plume' `
    -company 'poiscail' -version '1.5.0.0' -copyright 'poiscail'

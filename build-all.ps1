param([string]$Assembler = 'D:\zx\Tools\SjasmPlus\sjasmplus.exe')
$ErrorActionPreference = 'Stop'
Push-Location $PSScriptRoot
try {
    New-Item -ItemType Directory -Path build -Force | Out-Null
    & $Assembler --sym=directory-test.sym --lst=sarah_ftp_client_bsd1.lst assembly_mbbsd1.asm
    if ($LASTEXITCODE -ne 0) { throw 'BSDOS build failed' }
    & $Assembler --sym=directory-esx-test.sym --lst=sarah_ftp_client_esx2.lst assembly_mbesx2.asm
    if ($LASTEXITCODE -ne 0) { throw 'ESXDOS build failed' }
    & $Assembler --sym=build/next.sym --lst=build/next.lst assembly_next.asm
    if ($LASTEXITCODE -ne 0) { throw 'Next build failed' }
} finally { Pop-Location }

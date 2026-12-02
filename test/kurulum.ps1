$ErrorActionPreference = 'Stop'
$kok = Split-Path -Parent $PSScriptRoot
$t = Join-Path ([IO.Path]::GetTempPath()) ("defter-test-" + [guid]::NewGuid())
$env:DEFTER_KAYNAK = $kok; $env:DEFTER_HEDEF = Join-Path $t 'ikinci-beyin'; $env:DEFTER_KIP = ''
& (Join-Path $kok 'kur.ps1') | Out-Null
foreach ($f in 'CLAUDE.md','AGENTS.md','hafiza\ben.md','hafiza\son-oturum.md','.claude\settings.json','.claude\skills\not-al\SKILL.md','.gitignore') {
  if (-not (Test-Path (Join-Path $env:DEFTER_HEDEF $f))) { throw "EKSIK: $f" }
}
Set-Content (Join-Path $env:DEFTER_HEDEF 'notlar\deneme.md') 'not'
& (Join-Path $kok 'kur.ps1') | Out-Null
if ((Get-Content (Join-Path $env:DEFTER_HEDEF 'notlar\deneme.md')) -ne 'not') { throw 'ikinci kurulum notu bozdu' }
Set-Content (Join-Path $env:DEFTER_HEDEF 'CLAUDE.md') 'eski'
$env:DEFTER_KIP = 'guncelle'
& (Join-Path $kok 'kur.ps1') | Out-Null
if (-not (Select-String -Quiet -Path (Join-Path $env:DEFTER_HEDEF 'CLAUDE.md') -Pattern '@hafiza/ben.md')) { throw 'guncelleme CLAUDE.md yenilemedi' }
if ((Get-Content (Join-Path $env:DEFTER_HEDEF 'notlar\deneme.md')) -ne 'not') { throw 'guncelleme notu bozdu' }
Remove-Item -Recurse -Force $t
Write-Host 'GECTI'

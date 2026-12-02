# Defter - ikinci beyin kurulumu (Windows PowerShell)
#   Kur:       irm https://demliai.github.io/defter/kur.ps1 | iex
#   Guncelle:  $env:DEFTER_KIP='guncelle'; irm https://demliai.github.io/defter/kur.ps1 | iex
# Ortam: DEFTER_HEDEF (varsayilan %USERPROFILE%\ikinci-beyin), DEFTER_KAYNAK (yerel depo; test icin)
$ErrorActionPreference = 'Stop'
[Console]::OutputEncoding = [System.Text.Encoding]::UTF8
# Dosya bilerek yalniz ASCII: Windows PowerShell 5.1 BOM'suz UTF-8'i yerel kod sayfasiyla okur.
# Turkce harfler \uXXXX kacislariyla yazilir ve U ile cozulur.
function U([string]$s) { [regex]::Unescape($s) }

function Kur-Defter {
  param([string]$Kip = $env:DEFTER_KIP)
  $depo  = 'https://github.com/demliai/defter/archive/refs/heads/main.zip'
  $hedef = if ($env:DEFTER_HEDEF) { $env:DEFTER_HEDEF } else { Join-Path $HOME 'ikinci-beyin' }
  $guncelle = $Kip -in @('guncelle', '--guncelle', (U 'g\u00fcncelle'))

  $gecici = Join-Path ([IO.Path]::GetTempPath()) ("defter-" + [guid]::NewGuid())
  New-Item -ItemType Directory -Path $gecici | Out-Null
  try {
    if ($env:DEFTER_KAYNAK) {
      $kaynak = Join-Path $env:DEFTER_KAYNAK 'kasa'
    } else {
      $zip = Join-Path $gecici 'defter.zip'
      try { Invoke-WebRequest -UseBasicParsing -Uri $depo -OutFile $zip }
      catch { Write-Host "X Defter indirilemedi. Internet baglantini kontrol et." -ForegroundColor Red; return }
      Expand-Archive -Path $zip -DestinationPath $gecici
      $kaynak = Get-ChildItem -Path $gecici -Directory -Recurse -Depth 1 -Filter 'kasa' | Select-Object -First 1 -ExpandProperty FullName
    }
    if (-not $kaynak -or -not (Test-Path $kaynak)) { Write-Host "X Kurulum dosyalari bulunamadi." -ForegroundColor Red; return }

    if ($guncelle) {
      if (-not (Test-Path (Join-Path $hedef 'CLAUDE.md'))) { Write-Host "X $hedef icinde Defter yok. Once kurulum yap." -ForegroundColor Red; return }
      Copy-Item (Join-Path $kaynak 'CLAUDE.md'), (Join-Path $kaynak 'AGENTS.md') -Destination $hedef -Force
      $hs = Join-Path $hedef '.claude\skills'
      New-Item -ItemType Directory -Force -Path $hs | Out-Null
      Get-ChildItem (Join-Path $kaynak '.claude\skills') -Directory | ForEach-Object {
        $h = Join-Path $hs $_.Name
        if (Test-Path $h) { Remove-Item -Recurse -Force $h }
        Copy-Item -Recurse $_.FullName $h
      }
      foreach ($f in @('.claude\settings.json', '.gitignore')) {
        $h = Join-Path $hedef $f
        if (-not (Test-Path $h)) { Copy-Item (Join-Path $kaynak $f) $h }
      }
      Write-Host ((U "\u2713 Defter g\u00fcncellendi: ") + $hedef) -ForegroundColor Green
      Write-Host (U "  Notlar\u0131na, haf\u0131zana ve projelerine dokunulmad\u0131.")
      return
    }

    if (Test-Path $hedef) {
      Write-Host ("! " + $hedef + (U " zaten var. Notlar\u0131n silinmesin diye \u00fczerine yazmad\u0131m.")) -ForegroundColor Yellow
      Write-Host (U "  G\u00fcncellemek i\u00e7in:  `$env:DEFTER_KIP='guncelle'; irm https://demliai.github.io/defter/kur.ps1 | iex")
      return
    }

    New-Item -ItemType Directory -Path $hedef | Out-Null
    Get-ChildItem -Force $kaynak | Copy-Item -Recurse -Force -Destination $hedef
    Write-Host ((U "\u2713 Kasa haz\u0131r: ") + $hedef) -ForegroundColor Green

    if (-not (Get-Command claude -ErrorAction SilentlyContinue)) {
      Write-Host (U "! Claude Code bulunamad\u0131. \u00d6nce kur:  irm https://claude.ai/install.ps1 | iex") -ForegroundColor Yellow
    }
    Write-Host ""
    Write-Host (U "S\u0131radaki ad\u0131m: klas\u00f6re gir ve Claude'u a\u00e7.")
    Write-Host ""
    Write-Host "  cd `"$hedef`"; claude"
    Write-Host ""
  } finally {
    Remove-Item -Recurse -Force $gecici -ErrorAction SilentlyContinue
  }
}

Kur-Defter

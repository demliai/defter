#!/usr/bin/env bash
# Defter · ikinci beyin kurulumu (macOS / Linux)
#   Kur:       curl -fsSL https://demliai.github.io/defter/kur.sh | bash
#   Güncelle:  curl -fsSL https://demliai.github.io/defter/kur.sh | bash -s -- guncelle
# Ortam: DEFTER_HEDEF (varsayılan ~/ikinci-beyin), DEFTER_KAYNAK (yerel depo klasörü; test için)
set -euo pipefail

DEPO="https://github.com/demliai/defter/archive/refs/heads/main.tar.gz"
HEDEF="${DEFTER_HEDEF:-$HOME/ikinci-beyin}"
GOSTER="${HEDEF/#$HOME/\~}"
KIP="kur"
for a in "$@"; do
  case "$a" in
    guncelle|--guncelle|güncelle) KIP="guncelle" ;;
    -h|--help|yardim) echo "Kullanım: kur.sh [guncelle]"; exit 0 ;;
    *) echo "Bilinmeyen seçenek: $a" >&2; exit 2 ;;
  esac
done

yesil() { printf '\033[32m✓\033[0m %s\n' "$1"; }
sari()  { printf '\033[33m!\033[0m %s\n' "$1"; }
hata()  { printf '\033[31m✗\033[0m %s\n' "$1" >&2; exit 1; }

GECICI="$(mktemp -d)"
trap 'rm -rf "$GECICI"' EXIT

if [ -n "${DEFTER_KAYNAK:-}" ]; then
  KAYNAK="$DEFTER_KAYNAK/kasa"
else
  command -v curl >/dev/null || hata "curl bulunamadı."
  command -v tar  >/dev/null || hata "tar bulunamadı."
  curl -fsSL "$DEPO" | tar -xz -C "$GECICI" || hata "Defter indirilemedi. İnternet bağlantını kontrol et."
  KAYNAK="$(find "$GECICI" -mindepth 2 -maxdepth 2 -type d -name kasa | head -n1)"
fi
[ -d "$KAYNAK" ] || hata "Kurulum dosyaları bulunamadı."

if [ "$KIP" = "guncelle" ]; then
  [ -f "$HEDEF/CLAUDE.md" ] || hata "$HEDEF içinde Defter yok. Önce kurulum yap."
  cp "$KAYNAK/CLAUDE.md" "$KAYNAK/AGENTS.md" "$HEDEF/"
  mkdir -p "$HEDEF/.claude/skills"
  for s in "$KAYNAK/.claude/skills/"*/; do
    ad="$(basename "$s")"
    rm -rf "$HEDEF/.claude/skills/$ad"
    cp -R "$s" "$HEDEF/.claude/skills/$ad"
  done
  for f in .claude/settings.json .gitignore; do
    [ -e "$HEDEF/$f" ] || cp "$KAYNAK/$f" "$HEDEF/$f"
  done
  yesil "Defter güncellendi: $GOSTER"
  echo "  Notlarına, hafızana ve projelerine dokunulmadı."
  exit 0
fi

if [ -e "$HEDEF" ]; then
  sari "$GOSTER zaten var. Notların silinmesin diye üzerine yazmadım."
  echo "  Güncellemek için:  curl -fsSL https://demliai.github.io/defter/kur.sh | bash -s -- guncelle"
  echo "  Başka bir yere kurmak için:  DEFTER_HEDEF=~/baska-klasor ile çalıştır."
  exit 1
fi

mkdir -p "$HEDEF"
cp -R "$KAYNAK/." "$HEDEF/"
yesil "Kasa hazır: $GOSTER"

if ! command -v claude >/dev/null; then
  sari "Claude Code bulunamadı. Önce kur:  curl -fsSL https://claude.ai/install.sh | bash"
fi

echo
echo "Sıradaki adım: klasöre gir ve Claude'u aç."
echo
echo "  cd $GOSTER && claude"
echo

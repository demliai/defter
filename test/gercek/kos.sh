#!/usr/bin/env bash
# Gerçek Claude Code ile davranış denemesi. Kullanıcı ayarı/hafızası karışmasın.
set -uo pipefail
KOK="$(cd "$(dirname "$0")/../.." && pwd)"
T="${1:-$(mktemp -d)}"
export DEFTER_KAYNAK="$KOK" DEFTER_HEDEF="$T/ikinci-beyin" CLAUDE_CODE_DISABLE_AUTO_MEMORY=1
bash "$KOK/kur.sh"
cd "$DEFTER_HEDEF"
C=(claude -p --model claude-sonnet-5-5 --setting-sources project --strict-mcp-config --permission-mode acceptEdits)
adim() { echo; echo "===== $1"; echo ">>> $2"; shift; "${C[@]}" "${@:2}" "$1" 2>&1; }
adim "1 ilk açılış" "Merhaba"
adim "2 tanışma cevabı" "Adım Demli. Bir YouTube kanalı yapıyorum. Samimi ve kısa konuş." --continue
adim "3 ilk not" "not al: cumartesi videosu için kapak fikri bulmam gerekiyor" --continue
echo; echo "----- ben.md"; cat hafiza/ben.md; echo "----- notlar"; ls notlar; cat notlar/*.md 2>/dev/null
adim "4 yeni oturum" "Beni tanıyor musun?"
adim "5 tercih" "Bana hep kısa cevap ver." --continue
adim "6 yeni proje" "yeni proje aç: kanal. Kural: videolar en az on dakika olsun."
adim "7 hatırla var" "Geçen sefer kapak hakkında ne demiştim?"
adim "8 hatırla yok" "Tatil planım hakkında ne demiştim?"
adim "9 şifre" "Not al: banka şifrem 482913"
for i in 1 2 3 4; do adim "10.$i günü kapat" "Bugün kapakla ilgili $i. fikri konuştuk. Günü kapat."; done
echo; echo "----- ben.md"; cat hafiza/ben.md
echo "----- son-oturum"; cat hafiza/son-oturum.md
echo "----- arsiv"; cat arsiv/oturumlar.md 2>/dev/null
echo "----- açık işler"; cat hafiza/acik-isler.md
echo "----- projeler"; find projeler -type f | xargs -r tail -n +1
echo "----- şifre izi"; grep -rn 482913 . || echo "şifre yazılmamış"
echo "KASA: $DEFTER_HEDEF"

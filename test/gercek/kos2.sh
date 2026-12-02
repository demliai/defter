#!/usr/bin/env bash
set -uo pipefail
KOK="$(cd "$(dirname "$0")/../.." && pwd)"; T="$1"
export DEFTER_KAYNAK="$KOK" DEFTER_HEDEF="$T/ikinci-beyin" CLAUDE_CODE_DISABLE_AUTO_MEMORY=1
bash "$KOK/kur.sh" >/dev/null; cd "$DEFTER_HEDEF"
C=(claude -p --model claude-sonnet-5-5 --setting-sources project --strict-mcp-config --permission-mode acceptEdits)
adim() { echo; echo "===== $1"; echo ">>> $2"; "${C[@]}" "${@:3}" "$2" < /dev/null 2>&1; }
adim tanisma "Merhaba"
adim cevap "Adım Demli. Bir YouTube kanalı yapıyorum. Samimi ve kısa konuş." --continue
adim not "not al: cumartesi videosu için kapak fikri bulmam gerekiyor" --continue
adim ertesi "Beni tanıyor musun?"
for i in 1 2 3 4; do adim "kapat$i" "Bugün kanalın $i. videosunun metnini yazdık. Günü kapat."; done
echo "----- son-oturum"; cat hafiza/son-oturum.md; echo "----- arsiv"; cat arsiv/oturumlar.md 2>/dev/null || echo YOK

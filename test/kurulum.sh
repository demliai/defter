#!/usr/bin/env bash
# Kurulum betiğini yerel kaynakla dener: kurar, ikinci kurulumu reddeder, güncelleme notlara dokunmaz.
set -euo pipefail
KOK="$(cd "$(dirname "$0")/.." && pwd)"
T="$(mktemp -d)"; trap 'rm -rf "$T"' EXIT
export DEFTER_KAYNAK="$KOK" DEFTER_HEDEF="$T/ikinci-beyin"
bash "$KOK/kur.sh" >/dev/null
for f in CLAUDE.md AGENTS.md hafiza/ben.md hafiza/son-oturum.md hafiza/acik-isler.md ozel/BENI-OKU.md .claude/settings.json .claude/skills/not-al/SKILL.md .gitignore; do
  [ -f "$DEFTER_HEDEF/$f" ] || { echo "EKSİK: $f"; exit 1; }
done
for d in notlar projeler bilgi gunluk arsiv; do [ -d "$DEFTER_HEDEF/$d" ] || { echo "EKSİK klasör: $d"; exit 1; }; done
grep -q '@hafiza/ben.md' "$DEFTER_HEDEF/CLAUDE.md"
echo "not" > "$DEFTER_HEDEF/notlar/deneme.md"
if bash "$KOK/kur.sh" >/dev/null 2>&1; then echo "ikinci kurulum üzerine yazdı"; exit 1; fi
[ -f "$DEFTER_HEDEF/notlar/deneme.md" ]
echo "eski" > "$DEFTER_HEDEF/CLAUDE.md"; echo "Ad: Test" >> "$DEFTER_HEDEF/hafiza/ben.md"
bash "$KOK/kur.sh" guncelle >/dev/null
grep -q '@hafiza/ben.md' "$DEFTER_HEDEF/CLAUDE.md"
grep -q 'Ad: Test' "$DEFTER_HEDEF/hafiza/ben.md"
[ "$(cat "$DEFTER_HEDEF/notlar/deneme.md")" = "not" ]
[ "$(wc -l < "$KOK/kasa/CLAUDE.md")" -lt 200 ]
echo "GEÇTİ"

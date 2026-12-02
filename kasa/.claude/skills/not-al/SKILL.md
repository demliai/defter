---
name: not-al
description: Kullanıcının söylediğini Defter'e tarihli not olarak kaydeder. Tetik - "not al", "bunu kaydet", "unutmayayım", "şunu yaz bir yere".
---

# Not al

1. Bugünün tarihini kullan: `notlar/YYYY-AA-GG-kisa-konu.md`. Konu iki üç kelime, küçük harf, kelimeler tireyle (`2026-12-02-kapak-fikri.md`). Aynı adla dosya varsa sonuna `-2` ekle.
2. Dosya içeriği:
   ```markdown
   # <Kısa başlık>

   Tarih: YYYY-AA-GG

   <Kullanıcının söylediği, anlamı değiştirmeden>

   #etiket
   ```
   Etiket yalnız konu belliyse (`#video`, `#fikir`, `#iş`). Uydurma bağlam ekleme.
3. Not bir projeye aitse (`projeler/<ad>/` varsa) notun sonuna `Proje: [[projeler/<ad>/durum]]` satırı ekle.
4. Şifre, anahtar, kart ya da kimlik numarası içeriyorsa o kısmı yazma ve nedenini söyle.
5. Cevap tek satır: `Kaydettim: notlar/<dosya>.md`

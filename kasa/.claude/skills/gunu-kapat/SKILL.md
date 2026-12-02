---
name: gunu-kapat
description: Günün kısa özetini son oturum dosyasına yazar, yarım kalan işleri günceller, eski özetleri arşive taşır. Tetik - "günü kapat", "bugünü kapat", "oturumu kapat", "gün sonu".
---

# Günü kapat

1. Bu konuşmada ne yapıldığını, hangi notların alındığını ve neyin yarım kaldığını çıkar.
2. `hafiza/son-oturum.md` dosyasında açıklama paragrafının hemen altına, en üste yeni kart ekle:
   ```markdown
   ## YYYY-AA-GG SS:DD
   - Yapılan: ...
   - Notlar: notlar/... (varsa)
   - Yarım kalan: ... (varsa)
   ```
   Kart en çok beş satır. Saat için sistem saatine bak (`date +%H:%M` ya da PowerShell'de `Get-Date -Format HH:mm`). Aynı gün daha önce kart açılmış olsa bile yeni kart aç; eski kartları birleştirme ya da değiştirme.
3. Yeni kartı ekledikten sonra kartları say. Dosyada üçten fazla `## ` kartı varsa en eskileri `arsiv/oturumlar.md` dosyasının en üstüne taşı (dosya yoksa `# Oturum arşivi` başlığıyla aç). Hiçbir kartı silme.
4. `hafiza/acik-isler.md`: yarım kalanları `- [ ] iş (YYYY-AA-GG)` olarak ekle, bitenleri çıkar.
5. Kullanıcıya iki üç satırlık özet ver ve yarın nereden başlanacağını söyle.

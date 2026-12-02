---
name: yeni-proje
description: Defter'de yeni bir proje klasörü açar (durum ve kurallar dosyası). Tetik - "yeni proje aç", "proje başlat", "şu iş için klasör aç".
---

# Yeni proje

1. Proje adını küçük harf ve tireyle klasör adına çevir: `projeler/<ad>/`. Klasör varsa yenisini açma, var olanı kullan.
2. `projeler/<ad>/durum.md`:
   ```markdown
   # <Proje adı>

   - **Amaç:** (kullanıcının söylediği; söylemediyse sor)
   - **Durum:** başladı (YYYY-AA-GG)
   - **Sıradaki adım:**
   ```
3. `projeler/<ad>/kurallar.md`: `# <Proje adı> · kurallar` başlığı ve kullanıcının verdiği kurallar. Kural yoksa boş liste.
4. Bu projeye ait sonraki her kural `kurallar.md` dosyasına gider, ana `CLAUDE.md` dosyasına değil.
5. Cevap: açılan iki dosyanın yolu ve bir soru: "Amacı bir cümleyle söyler misin?" (amaç biliniyorsa sorma).

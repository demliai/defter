# Defter · Claude için ikinci beyin

Claude Code her yeni oturumda sıfırdan başlar. Defter, bilgisayarında duran bir klasör: içinde kim olduğun, notların, projelerin ve yarım kalan işlerin var. Claude her açılışta önce buna bakar, seni tanıyarak başlar.

Tamamen ücretsiz, Türkçe ve düz Markdown. Hesap, sunucu, Python ya da Git istemez.

## Kurulum (tek komut)

Önce [Claude Code](https://code.claude.com) kurulu olmalı.

**macOS / Linux** (terminal):

```bash
curl -fsSL https://demliai.github.io/defter/kur.sh | bash
```

**Windows** (PowerShell):

```powershell
irm https://demliai.github.io/defter/kur.ps1 | iex
```

Kurulum `~/ikinci-beyin` klasörünü açar ve sıradaki komutu yazar:

```bash
cd ~/ikinci-beyin && claude
```

İlk açılışta Claude kısa bir tanışma yapar: adın, ne üzerinde çalıştığın, nasıl konuşmasını istediğin. Sonra ilk notunu al:

```
> not al: cumartesi videosu için kapak fikri bulmam gerekiyor
Kaydettim: notlar/2026-12-02-kapak-fikri.md
```

Klasör zaten varsa kurulum üzerine yazmaz, durur.

## Günlük kullanım

| Söyle | Ne olur |
|---|---|
| `not al: ...` | `notlar/` altında tarihli bir dosya açar, yolunu söyler |
| `hatırla: ...` / `ne demiştim ...` | Notlarda arar, bulduğu dosyayı gösterir; bulamazsa "bulamadım" der, uydurmaz |
| `günü kapat` | Günün özetini `hafiza/son-oturum.md` dosyasına yazar, yarım işleri günceller; en yeni üç özet kalır, eskiler `arsiv/` klasörüne gider |
| `yeni proje aç: kanal` | `projeler/kanal/durum.md` ve `projeler/kanal/kurallar.md` açar; proje kuralı yalnız o projede geçerli |
| `haftalık özet` | Son yedi günü kaynaklarıyla özetler |
| `notları ayıkla` | Birikmiş notlar için öneri sunar, onayın olmadan hiçbir şeyi taşımaz |

Konuşurken bir tercih söylersen ("bana hep kısa cevap ver") Claude bunu `hafiza/ben.md` dosyasına ekler; ertesi gün tekrar söylemene gerek kalmaz.

## Klasörler

```
ikinci-beyin/
├─ CLAUDE.md        kurallar; açılışta hafıza dosyalarını içeri alır
├─ AGENTS.md        aynı kurallar, diğer ajanlar (Codex vb.) için
├─ hafiza/          ben.md · son-oturum.md · acik-isler.md
├─ notlar/          aldığın notlar, tarihli
├─ projeler/        her projenin kendi klasörü
├─ bilgi/           kalıcı öğrendiklerin
├─ gunluk/          günlük ve haftalık notlar
├─ arsiv/           eski oturum özetleri
└─ ozel/            Claude kendiliğinden bakmaz, Git'e gitmez
```

## Nasıl çalışıyor

`CLAUDE.md`, Claude Code'un her açılışta okuduğu dosyadır. Defter'in `CLAUDE.md` dosyası `@hafiza/ben.md`, `@hafiza/son-oturum.md` ve `@hafiza/acik-isler.md` satırlarıyla üç dosyayı daha içeri alır. Betik ya da arka plan servisi yok; hepsi Claude Code'un kendi özelliği.

## Obsidian

İstersen Obsidian'da "Klasörü kasa olarak aç" deyip `ikinci-beyin` klasörünü seç. Claude'un yazdığı notları anında görürsün. Şart değil; Defter onsuz da çalışır.

## Dikkat

- Şifre, kart bilgisi, API anahtarı yazdırma. Defter bunları kaydetmez ve seni uyarır; en güvenlisi hiç yazmamak.
- `CLAUDE.md` bir yasa değil, bağlamdır. Claude genelde uyar ama garantisi yoktur. Kesin olması gereken kurallar için Claude Code ayarlarını (izinler, hook'lar) kullan.
- `CLAUDE.md` dosyasını kısa tut (200 satırın altı).

## Güncelleme

```bash
curl -fsSL https://demliai.github.io/defter/kur.sh | bash -s -- guncelle
```

```powershell
$env:DEFTER_KIP='guncelle'; irm https://demliai.github.io/defter/kur.ps1 | iex
```

Yalnız Defter'in kendi dosyalarını (`CLAUDE.md`, `AGENTS.md`, `.claude/skills/`) yeniler. Notlarına, hafızana ve projelerine dokunmaz.

## Lisans

MIT. Demli · [youtube.com/@demliai](https://youtube.com/@demliai)

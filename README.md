# 🚀 Git Push Script

Bu script, tüm **git add → commit → push** sürecini tek komutla otomatik
olarak yapan kullanışlı bir Bash aracıdır.\
Değişiklikleri listeler, diff özetini gösterir, commit mesajı ister ve
remote'a gönderir.

------------------------------------------------------------------------

## 📌 Özellikler

-   📝 **Değişiklik kontrolü:** Çalışma dizininde değişiklik yoksa
    işlemi durdurur.
-   📋 **Kısa status çıktısı:** `git status -s` ile değişen dosyaları
    listeler.
-   🔍 **Diff özeti:** `git diff --stat` ile dosya bazlı değişim özetini
    gösterir.
-   ➕ **Otomatik `git add .`** işlemi.
-   💬 **Commit mesajı ister** (boş geçmeye izin vermez).
-   🤖 **Claude Code footer'lı commit mesajı** oluşturur.
-   🚀 **Otomatik push** işlemi gerçekleştirir.
-   ❌ Hatalı durumlarda açıklayıcı mesaj döner.

------------------------------------------------------------------------

## 📦 Kurulum

Script'i projenize ekleyin:

    git-push.sh

Çalıştırma izni verin:

``` bash
chmod +x git-push.sh
```

------------------------------------------------------------------------

## ▶️ Kullanım

Terminalde projenizin dizininde şu komutu çalıştırın:

``` bash
./git-push.sh
```

Script sizden commit mesajı isteyecek:

    💬 Enter your commit message:

Mesajı girince otomatik olarak commit + push işlemi yapılır.

------------------------------------------------------------------------

## 🧱 Örnek Çalışma

    📋 Current changes:
     M src/app.js
    ?? new-file.txt

    📝 Changes summary:
     src/app.js   | 5 +++--
     new-file.txt | 1 +

    💬 Enter your commit message:
    UI hataları düzeltildi

    📦 Creating commit...
    🚀 Pushing to remote...

    ✓ PUSH SUCCESSFUL!

------------------------------------------------------------------------

## 🛠 Gereksinimler

-   Bash
-   Git 2.x veya üzeri
-   Remote bağlantısı (GitHub, GitLab vb.) tanımlı olmalı

------------------------------------------------------------------------

## 📄 Lisans

MIT License\
Dilediğin gibi kullanabilir, geliştirebilir ve paylaşabilirsin.

# Sünnet Zikir — Teknik Tasarım Dokümanı (MVP v1.0.0)

## 1. Amaç ve Kapsam
Peygamber Efendimizin (s.a.v.) sahih hadislerle tavsiye ettiği günlük zikirleri **Arapça metin, Türkçe okunuş, Türkçe mana ve sahih hadis kaynağı** ile sunan, tamamen çevrimdışı çalışan, vakit bazlı ve gün içi aralıklı hatırlatmalar gönderen, GitHub Releases üzerinden kendini güncelleyebilen Flutter mobil uygulaması.

## 2. Mimari ve Modüller
```
lib/
├── main.dart                     # Uygulama girişi, tema, servis başlatma
├── models/
│   ├── dhikr.dart                # Zikir veri modeli ve vakit kategorileri
│   ├── reminder_settings.dart    # Vakit + gün içi aralık hatırlatma ayarları
│   └── update_info.dart          # GitHub Release sürüm bilgisi modeli
├── data/
│   └── dhikr_catalog.dart        # Sahih hadis kaynaklı sünnet zikirleri kataloğu
├── state/
│   └── app_state.dart            # ChangeNotifier: günlük sayaç, ayarlar, gün sıfırlama
├── services/
│   ├── storage_service.dart      # SharedPreferences ile yerel kalıcılık
│   ├── notification_service.dart # flutter_local_notifications (vakit + aralıklı bildirim)
│   └── update_service.dart       # GitHub Releases API kontrolü, APK indirme & kurulum
├── theme/
│   └── app_theme.dart            # Sıcak zümrüt / krem & koyu gece teması
└── screens/
    ├── home_screen.dart          # Günlük ilerleme + vakitlere göre zikir listesi
    ├── dhikr_detail_screen.dart  # Arapça/Türkçe/mana/kaynak + titreşimli sayaç
    └── settings_screen.dart      # Hatırlatma ayarları + sürüm/güncelleme kontrolü
```

## 3. Veri Akışı ve Kalıcılık
- Tüm zikir sayaçları gün anahtarıyla (`YYYY-MM-DD`) `SharedPreferences` içinde tutulur; gün değiştiğinde sayaçlar otomatik sıfırlanır.
- Hatırlatma ayarları her değişiklikte kaydedilir ve `NotificationService.rescheduleAll()` çağrısı ile mevcut zamanlanmış yerel bildirimler güncellenir.

## 4. Hatırlatma Sistemi
- **Vakit Bazlı (Günlük Tekrarlı):** Sabah (`07:30`), Akşam (`18:30`), Uyku (`22:30`) — her biri açılıp kapatılabilir ve saati değiştirilebilir.
- **Gün İçi Aralıklı:** Kullanıcının seçtiği başlangıç–bitiş penceresinde (varsayılan `09:00–21:00`) seçilen aralıkla (`2` veya `3` saat) rastgele/sıralı sünnet zikri ve kısa manası yerel bildirim olarak zamanlanır.

## 5. GitHub APK Derleme & Uygulama İçi Güncelleme
- **GitHub Actions (`.github/workflows/release-apk.yml`):** `v*` tag'i push'landığında veya manuel tetiklendiğinde Flutter Android release APK'sını kalıcı keystore ile imzalar ve GitHub Release'e `sunnet-zikir-vX.Y.Z.apk` olarak yükler.
- **Uygulama İçi Güncelleyici (`UpdateService`):**
  1. Uygulama açılışında (veya Ayarlar'dan manuel kontrolle) `https://api.github.com/repos/mynode32/sunnet-zikir/releases/latest` adresini sorgular.
  2. `tag_name` semantik sürüm karşılaştırması yapar (`1.0.1 > 1.0.0`).
  3. Yeni sürüm varsa kullanıcıya güncelleme penceresi gösterir, `.apk` dosyasını ilerleme çubuğuyla indirir ve Android paket yükleyicisini (`open_filex` + `REQUEST_INSTALL_PACKAGES`) açarak tek dokunuşla mevcut uygulamanın üzerine günceller.

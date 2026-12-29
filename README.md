# Sünnet Zikir

Peygamber Efendimizin (s.a.v.) sahih hadislerle tavsiye ettiği günlük zikirleri **Arapça metni, Türkçe okunuşu, Türkçe manası ve hadis kaynağı** ile sunan, vakit bazlı ve gün içi aralıklı hatırlatmalar gönderen, GitHub Releases üzerinden kendini güncelleyebilen Flutter mobil uygulaması.

## APK İndirme
En güncel Android APK dosyasını **Releases** sekmesinden indirebilirsiniz:
- `https://github.com/mynode32/sunnet-zikir/releases/latest`

## Yeni Sürüm Yayınlama (Otomatik Güncelleme)
1. `pubspec.yaml` içindeki `version` değerini artırın (ör. `1.0.1+2`).
2. Değişiklikleri commit'leyip yeni sürüm etiketiyle push'layın:
   ```bash
   git tag v1.0.1
   git push origin main --tags
   ```
3. GitHub Actions otomatik olarak yeni APK'yı derleyip GitHub Release oluşturur.
4. Mevcut kullanıcıların telefonundaki uygulama açılışta yeni sürümü otomatik algılar ve tek dokunuşla güncelleme sunar.

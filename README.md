# İkinciBahar – başlangıç projesi

Bu paket, İkinciBahar için Flutter tabanlı ilk arayüz prototipidir.

## İçerik
- Bordo, krem ve altın renk sistemi
- Karşılama ekranı
- Üyelik formu taslağı
- 30+ doğum tarihi kontrolü (arayüz seviyesinde)
- Tanışma amacı seçimi
- Telefon ve selfie doğrulaması için sonraki adım bilgilendirmesi

## Önemli
Bu paket henüz çalışan bir tanışma uygulaması değildir.
Gerçek SMS/OTP, sunucu, Supabase veritabanı, kamera, canlılık tespiti,
yüz eşleştirme, sohbet, moderasyon ve ödeme entegrasyonları eklenmemiştir.
Doğum tarihi kontrolü de sunucu tarafında tekrar uygulanmalıdır.

## Çalıştırma
Flutter SDK kurulu bir geliştirme ortamında:
1. Paketi açın.
2. `flutter pub get`
3. `flutter run`

Telefon üzerinden geliştirme için FlutterFlow gibi bulut tabanlı görsel araç kullanılabilir.
Kaynak kodu GitHub üzerinde saklanabilir. iOS/Android mağaza derlemeleri ayrıca yapılandırılmalıdır.

## Sonraki geliştirme adımı
Önce Supabase projesi, veri şeması ve telefon OTP akışı kurulmalı;
ardından kamera tabanlı selfie/liveness sağlayıcısı güvenlik ve KVKK incelemesinden geçirilerek bağlanmalıdır.

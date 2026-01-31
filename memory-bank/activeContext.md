# Active Context: Mistik Aura Fal Yorumcusu

## Şu Anki Odak
Tüm temel özellikler tamamlandı. Uygulama çalışır durumda.

## Son Değişiklikler
- Gemini API entegrasyonu tamamlandı
- Tüm fal akış sayfaları oluşturuldu
- GoRouter ile routing yapılandırması kuruldu
- Provider state management eklendi
- Image picker entegrasyonu yapıldı
- Kullanıcı soru formu, fotoğraf çekme, rüya girişi ve sonuç sayfaları hazır

## Tamamlanan Adımlar
1. ✅ Memory Bank dosyalarını oluştur
2. ✅ Flutter projesi oluştur
3. ✅ Gerekli paketleri ekle (Gemini, image_picker, go_router, provider)
4. ✅ Tema yapısını kur
5. ✅ HomeView'ı tasarla
6. ✅ Özel butonları oluştur
7. ✅ Model sınıflarını oluştur
8. ✅ Servis katmanlarını oluştur
9. ✅ Provider'ları oluştur
10. ✅ Fal akış sayfalarını oluştur
11. ✅ Routing'i kur
12. ✅ Uygulamayı test et

## Kullanıcının Yapması Gerekenler
1. **Gemini API Key**: `lib/core/constants/app_constants.dart` dosyasında `geminiApiKey` değişkenine kendi API key'ini eklemeli
2. **Test**: Uygulamayı kullanarak fal akışlarını test etmeli
3. **Firebase (opsiyonel)**: Google Sign-In için Firebase yapılandırması yapılabilir

## Aktif Kararlar ve Değerlendirmeler
- **Renk Paleti**: Mistik koyu lacivert (#1a1a3e) ve altın sarısı (#FFD700)
- **Ana Buton**: Kahve Falı - Ekranın merkezinde, büyük ve yuvarlatılmış
- **Alt Butonlar**: El Falı ve Rüya Yorumcusu - Yan yana, daha küçük
- **İkonlar**: Fincan ve cezve için placeholder kullanılacak

## Önemli Desenler ve Tercihler
- Clean Architecture prensiplerine uygun klasör yapısı
- Widget'ları küçük ve yeniden kullanılabilir tutmak
- Tema renklerini merkezi bir yerde tanımlamak

## Öğrenilenler ve Proje İçgörüleri
- Proje yeni başladı, henüz öğrenilen pattern yok
- Firebase entegrasyonu için FlutterFire CLI kullanılacak

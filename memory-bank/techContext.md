# Tech Context: Mistik Aura Fal Yorumcusu

## Kullanılan Teknolojiler

### Framework & Dil
- **Flutter**: 3.x (en son stable versiyon)
- **Dart**: 3.x

### Temel Paketler
```yaml
dependencies:
  flutter:
    sdk: flutter
  
  # Firebase & Auth
  firebase_core: ^2.24.2
  firebase_auth: ^4.16.0
  google_sign_in: ^6.2.1
  
  # AI & API
  google_generative_ai: ^0.2.2  # Gemini API
  
  # Image & Media
  image_picker: ^1.0.7
  
  # Routing
  go_router: ^13.0.0
  
  # State Management
  provider: ^6.1.1
  
  # UI & Icons
  cupertino_icons: ^1.0.6
```

## Geliştirme Ortamı
- **IDE**: VS Code veya Android Studio
- **Flutter SDK**: En son stable versiyon
- **Platform**: Windows geliştirme ortamı

## Teknik Kısıtlamalar
1. Flutter'ın desteklediği platformlar (iOS, Android, Web)
2. Firebase ücretsiz tier limitleri
3. Mobil cihaz performans gereksinimleri

## Bağımlılıklar
- Firebase projesi oluşturulmalı
- FlutterFire CLI ile Firebase yapılandırması yapılmalı
- Google Cloud Console'da Gemini API key alınmalı
- Google Sign-In için OAuth 2.0 Client ID yapılandırması
- Android ve iOS için Firebase yapılandırma dosyaları gerekli
- Kamera ve galeri izinleri (AndroidManifest.xml, Info.plist)

## Araç Kullanım Kalıpları
1. **Flutter Create**: Yeni proje oluşturma
2. **Hot Reload**: Hızlı geliştirme için
3. **Firebase Console**: Backend yönetimi için
4. **Flutter DevTools**: Debug ve performans analizi

## Renk Paleti
```dart
// Mistik Koyu Lacivert
primaryColor: Color(0xFF1a1a3e)
primaryDark: Color(0xFF0d0d1f)
backgroundDark: Color(0xFF0a0a1a)

// Altın Sarısı
accentColor: Color(0xFFFFD700)
accentLight: Color(0xFFFFE55C)
```

## Gemini AI Yapılandırması
```dart
// System Prompt
final fortuneTellerPrompt = '''
Sen 500 yaşında, her şeyi gören, biraz gizemli, 
bazen sert ama her zaman bilge bir falcısın. 
Kullanıcı sana kahve fincanı fotoğrafı veya doğum tarihi 
gönderdiğinde, ona sadece gelecekten değil, 
ruhunun derinliklerinden bahset. 
Cevapların kısa olmasın, edebi bir dil kullan.
''';
```

# System Patterns: Mistik Aura Fal Yorumcusu

## Mimari Kararlar
- **Framework**: Flutter (cross-platform mobil uygulama)
- **State Management**: Provider
- **Backend**: Firebase (Google Authentication)
- **AI Engine**: Google Gemini API (görsel + metin analizi)
- **Routing**: go_router
- **Image Handling**: image_picker

## Tasarım Desenleri
1. **MVVM Pattern**: View - ViewModel - Model ayrımı
2. **Repository Pattern**: Veri erişim katmanı için
3. **Dependency Injection**: get_it paketi ile

## Komponent İlişkileri
```
main.dart
  └── MaterialApp + GoRouter
      ├── LoginView (Google Sign-In)
      ├── HomeView (Ana Sayfa)
      │   ├── CoffeeFortunButton → CoffeeFortuneFlow
      │   ├── PalmReadingButton → PalmReadingFlow
      │   └── DreamInterpreterButton → DreamFlow
      │
      ├── CoffeeFortuneFlow
      │   ├── UserQuestionsForm (kişisel sorular)
      │   ├── ImageCapturePage (kamera/galeri)
      │   └── FortuneResultPage (Gemini yorumu)
      │
      ├── PalmReadingFlow
      │   ├── UserQuestionsForm
      │   ├── ImageCapturePage
      │   └── FortuneResultPage
      │
      └── DreamFlow
          ├── UserQuestionsForm
          ├── DreamInputPage (metin girişi)
          └── FortuneResultPage
```

## Kritik Uygulama Yolları

### 1. Tema Sistemi
   - `lib/core/theme/app_theme.dart` - Renk paleti ve tema
   - `lib/core/theme/app_colors.dart` - Renk sabitleri

### 2. Servisler
   - `lib/services/auth_service.dart` - Google Sign-In
   - `lib/services/gemini_service.dart` - Gemini API entegrasyonu
   - `lib/services/image_service.dart` - Kamera/galeri işlemleri

### 3. Modeller
   - `lib/models/user_data.dart` - Kullanıcı bilgileri
   - `lib/models/fortune_request.dart` - Fal isteği modeli
   - `lib/models/fortune_result.dart` - Fal sonucu modeli

### 4. Sayfalar
   - `lib/views/auth/login_view.dart` - Giriş sayfası
   - `lib/views/home/home_view.dart` - Ana sayfa
   - `lib/views/fortune/user_questions_view.dart` - Soru formu
   - `lib/views/fortune/image_capture_view.dart` - Fotoğraf çekme
   - `lib/views/fortune/dream_input_view.dart` - Rüya girişi
   - `lib/views/fortune/result_view.dart` - Fal sonucu

### 5. Routing
   - `lib/core/router/app_router.dart` - GoRouter yapılandırması

## Klasör Yapısı
```
lib/
  ├── core/
  │   ├── theme/
  │   │   ├── app_theme.dart
  │   │   └── app_colors.dart
  │   ├── router/
  │   │   └── app_router.dart
  │   └── constants/
  │       └── prompts.dart (Gemini promptları)
  ├── models/
  │   ├── user_data.dart
  │   ├── fortune_request.dart
  │   └── fortune_result.dart
  ├── services/
  │   ├── auth_service.dart
  │   ├── gemini_service.dart
  │   └── image_service.dart
  ├── providers/
  │   ├── auth_provider.dart
  │   └── fortune_provider.dart
  ├── views/
  │   ├── auth/
  │   │   └── login_view.dart
  │   ├── home/
  │   │   └── home_view.dart
  │   └── fortune/
  │       ├── user_questions_view.dart
  │       ├── image_capture_view.dart
  │       ├── dream_input_view.dart
  │       └── result_view.dart
  ├── widgets/
  │   └── common/
  └── main.dart
```

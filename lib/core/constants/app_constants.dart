class AppConstants {
  static const String appName = 'Mistik Aura';
  static const String appSubtitle = 'Fal Yorumcusu';
  
  static const String geminiApiKey = 'YOUR_GEMINI_API_KEY_HERE';
  
  static const int minFortuneLength = 300;
  static const int maxImageSizeMB = 5;
}

enum FortuneType {
  coffee,
  palm,
  dream,
}

extension FortuneTypeExtension on FortuneType {
  String get displayName {
    switch (this) {
      case FortuneType.coffee:
        return 'Kahve Falı';
      case FortuneType.palm:
        return 'El Falı';
      case FortuneType.dream:
        return 'Rüya Yorumcusu';
    }
  }
}

import 'dart:typed_data';
import 'package:google_generative_ai/google_generative_ai.dart';
import '../core/constants/app_constants.dart';
import '../core/constants/prompts.dart';
import '../models/fortune_request.dart';
import '../models/fortune_result.dart';

class GeminiService {
  late final GenerativeModel _model;
  late final GenerativeModel _visionModel;

  GeminiService() {
    _model = GenerativeModel(
      model: 'gemini-pro',
      apiKey: AppConstants.geminiApiKey,
    );

    _visionModel = GenerativeModel(
      model: 'gemini-pro-vision',
      apiKey: AppConstants.geminiApiKey,
    );
  }

  Future<FortuneResult> getFortune(FortuneRequest request) async {
    try {
      String interpretation;

      switch (request.fortuneType) {
        case FortuneType.coffee:
          interpretation = await _getCoffeeFortune(request);
          break;
        case FortuneType.palm:
          interpretation = await _getPalmReading(request);
          break;
        case FortuneType.dream:
          interpretation = await _getDreamInterpretation(request);
          break;
      }

      return FortuneResult(
        fortuneType: request.fortuneType,
        interpretation: interpretation,
        timestamp: DateTime.now(),
        userName: request.userData.name,
      );
    } catch (e) {
      throw Exception('Fal yorumu alınırken bir hata oluştu: $e');
    }
  }

  Future<String> _getCoffeeFortune(FortuneRequest request) async {
    if (!request.hasImage) {
      throw Exception('Kahve falı için fotoğraf gereklidir');
    }

    final prompt = GeminiPrompts.getCoffeeFortunePrompt(
      userName: request.userData.name,
      birthDate: request.userData.birthDate,
      gender: request.userData.gender,
      additionalInfo: request.userData.additionalInfo,
    );

    final content = [
      Content.multi([
        TextPart(prompt),
        DataPart('image/jpeg', request.imageData!),
      ])
    ];

    final response = await _visionModel.generateContent(content);
    return response.text ?? 'Fal yorumu alınamadı';
  }

  Future<String> _getPalmReading(FortuneRequest request) async {
    if (!request.hasImage) {
      throw Exception('El falı için fotoğraf gereklidir');
    }

    final prompt = GeminiPrompts.getPalmReadingPrompt(
      userName: request.userData.name,
      birthDate: request.userData.birthDate,
      gender: request.userData.gender,
      additionalInfo: request.userData.additionalInfo,
    );

    final content = [
      Content.multi([
        TextPart(prompt),
        DataPart('image/jpeg', request.imageData!),
      ])
    ];

    final response = await _visionModel.generateContent(content);
    return response.text ?? 'El falı yorumu alınamadı';
  }

  Future<String> _getDreamInterpretation(FortuneRequest request) async {
    if (!request.hasDreamText) {
      throw Exception('Rüya yorumu için rüya metni gereklidir');
    }

    final prompt = GeminiPrompts.getDreamInterpretationPrompt(
      userName: request.userData.name,
      birthDate: request.userData.birthDate,
      gender: request.userData.gender,
      dreamText: request.dreamText!,
      additionalInfo: request.userData.additionalInfo,
    );

    final content = [Content.text(prompt)];
    final response = await _model.generateContent(content);
    return response.text ?? 'Rüya yorumu alınamadı';
  }
}

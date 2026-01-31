import 'dart:typed_data';
import 'package:flutter/material.dart';
import '../core/constants/app_constants.dart';
import '../models/user_data.dart';
import '../models/fortune_request.dart';
import '../models/fortune_result.dart';
import '../services/gemini_service.dart';
import '../services/image_service.dart';

class FortuneProvider with ChangeNotifier {
  final GeminiService _geminiService = GeminiService();
  final ImageService _imageService = ImageService();

  UserData? _userData;
  Uint8List? _imageData;
  String? _dreamText;
  FortuneResult? _lastResult;
  bool _isLoading = false;
  String? _error;

  UserData? get userData => _userData;
  Uint8List? get imageData => _imageData;
  String? get dreamText => _dreamText;
  FortuneResult? get lastResult => _lastResult;
  bool get isLoading => _isLoading;
  String? get error => _error;

  void setUserData(UserData data) {
    _userData = data;
    notifyListeners();
  }

  void setDreamText(String text) {
    _dreamText = text;
    notifyListeners();
  }

  Future<void> pickImageFromCamera() async {
    try {
      _error = null;
      final imageBytes = await _imageService.pickImageFromCamera();
      if (imageBytes != null) {
        _imageData = imageBytes;
        notifyListeners();
      }
    } catch (e) {
      _error = e.toString();
      notifyListeners();
    }
  }

  Future<void> pickImageFromGallery() async {
    try {
      _error = null;
      final imageBytes = await _imageService.pickImageFromGallery();
      if (imageBytes != null) {
        _imageData = imageBytes;
        notifyListeners();
      }
    } catch (e) {
      _error = e.toString();
      notifyListeners();
    }
  }

  Future<FortuneResult?> getFortune(FortuneType fortuneType) async {
    if (_userData == null) {
      _error = 'Kullanıcı bilgileri eksik';
      notifyListeners();
      return null;
    }

    if (fortuneType != FortuneType.dream && _imageData == null) {
      _error = 'Fotoğraf gereklidir';
      notifyListeners();
      return null;
    }

    if (fortuneType == FortuneType.dream && (_dreamText == null || _dreamText!.isEmpty)) {
      _error = 'Rüya metni gereklidir';
      notifyListeners();
      return null;
    }

    try {
      _isLoading = true;
      _error = null;
      notifyListeners();

      final request = FortuneRequest(
        fortuneType: fortuneType,
        userData: _userData!,
        imageData: _imageData,
        dreamText: _dreamText,
      );

      final result = await _geminiService.getFortune(request);
      _lastResult = result;
      _isLoading = false;
      notifyListeners();

      return result;
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
      return null;
    }
  }

  void clearData() {
    _userData = null;
    _imageData = null;
    _dreamText = null;
    _error = null;
    notifyListeners();
  }

  void clearError() {
    _error = null;
    notifyListeners();
  }
}

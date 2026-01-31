import 'dart:typed_data';
import '../core/constants/app_constants.dart';
import 'user_data.dart';

class FortuneRequest {
  final FortuneType fortuneType;
  final UserData userData;
  final Uint8List? imageData;
  final String? dreamText;

  FortuneRequest({
    required this.fortuneType,
    required this.userData,
    this.imageData,
    this.dreamText,
  });

  bool get hasImage => imageData != null;
  bool get hasDreamText => dreamText != null && dreamText!.isNotEmpty;

  Map<String, dynamic> toJson() {
    return {
      'fortuneType': fortuneType.name,
      'userData': userData.toJson(),
      'hasImage': hasImage,
      'hasDreamText': hasDreamText,
      'dreamText': dreamText,
    };
  }
}

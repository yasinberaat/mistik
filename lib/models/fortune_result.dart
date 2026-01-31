import '../core/constants/app_constants.dart';

class FortuneResult {
  final FortuneType fortuneType;
  final String interpretation;
  final DateTime timestamp;
  final String userName;

  FortuneResult({
    required this.fortuneType,
    required this.interpretation,
    required this.timestamp,
    required this.userName,
  });

  Map<String, dynamic> toJson() {
    return {
      'fortuneType': fortuneType.name,
      'interpretation': interpretation,
      'timestamp': timestamp.toIso8601String(),
      'userName': userName,
    };
  }

  factory FortuneResult.fromJson(Map<String, dynamic> json) {
    return FortuneResult(
      fortuneType: FortuneType.values.firstWhere(
        (e) => e.name == json['fortuneType'],
      ),
      interpretation: json['interpretation'] as String,
      timestamp: DateTime.parse(json['timestamp'] as String),
      userName: json['userName'] as String,
    );
  }
}

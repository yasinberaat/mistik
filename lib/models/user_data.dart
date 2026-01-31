class UserData {
  final String name;
  final String birthDate;
  final String gender;
  final String? additionalInfo;

  UserData({
    required this.name,
    required this.birthDate,
    required this.gender,
    this.additionalInfo,
  });

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'birthDate': birthDate,
      'gender': gender,
      'additionalInfo': additionalInfo,
    };
  }

  factory UserData.fromJson(Map<String, dynamic> json) {
    return UserData(
      name: json['name'] as String,
      birthDate: json['birthDate'] as String,
      gender: json['gender'] as String,
      additionalInfo: json['additionalInfo'] as String?,
    );
  }
}

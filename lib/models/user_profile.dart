class UserProfile {
  UserProfile({
    required this.age,
    required this.capital,
    required this.risk,
    required this.preference,
    required this.halalOnly,
  });

  final int age;
  final double capital;
  final String risk;
  final String preference;
  final bool halalOnly;

  Map<String, dynamic> toJson() => {
        'age': age,
        'capital': capital,
        'risk': risk,
        'preference': preference,
        'halalOnly': halalOnly,
      };

  factory UserProfile.fromJson(Map<String, dynamic> json) => UserProfile(
        age: (json['age'] as num?)?.toInt() ?? 30,
        capital: (json['capital'] as num?)?.toDouble() ?? 100000,
        risk: json['risk'] as String? ?? 'medium',
        preference: json['preference'] as String? ?? 'dividends',
        halalOnly: json['halalOnly'] as bool? ?? true,
      );
}

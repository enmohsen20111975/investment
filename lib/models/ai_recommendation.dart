class AiRecommendation {
  AiRecommendation({
    required this.allocation,
    required this.note,
    required this.egx30,
    required this.inflation,
  });

  final Map<String, double> allocation;
  final String note;
  final double egx30;
  final double inflation;

  Map<String, dynamic> toJson() => {
        'allocation': allocation,
        'note': note,
        'egx30': egx30,
        'inflation': inflation,
      };

  factory AiRecommendation.fromJson(Map<String, dynamic> json) {
    final raw = Map<String, dynamic>.from(json['allocation'] as Map);
    return AiRecommendation(
      allocation: raw.map((k, v) => MapEntry(k, (v as num).toDouble())),
      note: json['note'] as String,
      egx30: (json['egx30'] as num).toDouble(),
      inflation: (json['inflation'] as num).toDouble(),
    );
  }
}

class CaseBaseline {
  final int urineStartMl;
  final Map<String, int> drainsStartMlById;
  final int bloodLossStartMl;

  const CaseBaseline({
    this.urineStartMl = 0,
    this.drainsStartMlById = const {},
    this.bloodLossStartMl = 0,
  });

  int get drainsStartTotal => drainsStartMlById.values.fold(0, (a, b) => a + b);

  CaseBaseline copyWith({
    int? urineStartMl,
    Map<String, int>? drainsStartMlById,
    int? bloodLossStartMl,
  }) {
    return CaseBaseline(
      urineStartMl: urineStartMl ?? this.urineStartMl,
      drainsStartMlById: drainsStartMlById ?? this.drainsStartMlById,
      bloodLossStartMl: bloodLossStartMl ?? this.bloodLossStartMl,
    );
  }
}
class Enrollment {
  const Enrollment({
    required this.id,
    required this.courseTitle,
    required this.targetDate,
    required this.status,
    required this.progressPercent,
    required this.notes,
  });

  final String id;
  final String courseTitle;
  final DateTime targetDate;
  final String status;
  final int progressPercent;
  final String notes;

  bool get isCompleted => status == 'Completed' || progressPercent >= 100;

  Enrollment copyWith({
    String? id,
    String? courseTitle,
    DateTime? targetDate,
    String? status,
    int? progressPercent,
    String? notes,
  }) {
    return Enrollment(
      id: id ?? this.id,
      courseTitle: courseTitle ?? this.courseTitle,
      targetDate: targetDate ?? this.targetDate,
      status: status ?? this.status,
      progressPercent: progressPercent ?? this.progressPercent,
      notes: notes ?? this.notes,
    );
  }
}

class PendingQuestionModel {
  final String id;
  final String studentId;
  final String title;
  final String description;
  final List<String> categoryIds;
  final String createdAt;
  final String updatedAt;
  final String studentName;
  final bool isAnsweredByMe;

  PendingQuestionModel({
    required this.id,
    required this.studentId,
    required this.title,
    required this.description,
    required this.categoryIds,
    required this.createdAt,
    required this.updatedAt,
    required this.studentName,
    required this.isAnsweredByMe,
  });

  factory PendingQuestionModel.fromJson(Map<String, dynamic> json) {
    return PendingQuestionModel(
      id: json["id"].toString(),
      studentId: json["student_id"].toString(),
      title: json["title"] ?? "",
      description: json["description"] ?? "",
      categoryIds: (json["category_id"] as List?)
          ?.map((e) => e.toString())
          .toList() ??
          [],
      createdAt: json["created_at"] ?? "",
      updatedAt: json["updated_at"] ?? "",
      studentName: json["student_name"] ?? "",
      isAnsweredByMe: (json["is_answered_by_me"] ?? 0) == 1,
    );
  }
}
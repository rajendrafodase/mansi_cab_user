class PopularQuestionResponse {
  final String status;
  final List<PopularQuestionModel> data;

  PopularQuestionResponse({
    required this.status,
    required this.data,
  });

  factory PopularQuestionResponse.fromJson(Map<String, dynamic> json) {
    return PopularQuestionResponse(
      status: json["status"] ?? "",
      data: (json["data"] as List? ?? [])
          .map((e) => PopularQuestionModel.fromJson(e))
          .toList(),
    );
  }
}

class PopularQuestionModel {
  final int id;
  final String title;
  final String description;
  final String createdAt;
  final String studentName;
  final int studentId;
  final List<String> categoryName;
  final int answersCount;
  final String? attachmentUrl;
  final String? fileType;
  final bool isBookmarked;
  final String postedAt;

  PopularQuestionModel({
    required this.id,
    required this.title,
    required this.description,
    required this.createdAt,
    required this.studentName,
    required this.studentId,
    required this.categoryName,
    required this.answersCount,
    this.attachmentUrl,
    this.fileType,
    required this.isBookmarked,
    required this.postedAt,
  });

  factory PopularQuestionModel.fromJson(Map<String, dynamic> json) {
    return PopularQuestionModel(
      id: json["id"] ?? 0,
      title: json["title"] ?? "",
      description: json["description"] ?? "",
      createdAt: json["created_at"] ?? "",
      studentName: json["student_name"] ?? "",
      studentId: json["student_id"] ?? 0,
      categoryName:
      (json["category_name"] as List? ?? []).map((e) => e.toString()).toList(),
      answersCount: json["answers_count"] ?? 0,
      attachmentUrl: json["attachment_url"],
      fileType: json["file_type"],
      isBookmarked: json["is_bookmarked"] ?? false,
      postedAt: json["posted_at"] ?? "",
    );
  }
}
class QuestionResponse {
  final String status;
  final List<QuestionData> data;

  QuestionResponse({required this.status, required this.data});

  factory QuestionResponse.fromJson(Map<String, dynamic> json) {
    return QuestionResponse(
      status: json['status'] as String? ?? '',
      data:
          (json['data'] as List<dynamic>?)
              ?.map((e) => QuestionData.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
    );
  }

  Map<String, dynamic> toJson() {
    return {'status': status, 'data': data.map((e) => e.toJson()).toList()};
  }
}

class QuestionData {
  final int? id;
  final String? title;
  final String? description;
  final String? createdAt;
  final String? studentName;
  final int? studentId;
  final List<String>? categoryName;
  final int? answersCount;
  final String? attachmentUrl;
  final String? fileType;
  final bool? isBookmarked;
  final String? postedAt;

  QuestionData({
    required this.id,
    required this.title,
    required this.description,
    required this.createdAt,
    required this.studentName,
    required this.studentId,
    required this.categoryName,
    required this.answersCount,
    required this.attachmentUrl,
    required this.fileType,
    required this.isBookmarked,
    required this.postedAt,
  });

  factory QuestionData.fromJson(Map<String, dynamic> json) {
    return QuestionData(
      id: json['id'] as int?,
      title: json['title'] as String?,
      description: json['description'] as String?,
      createdAt: json['created_at'] as String?,
      studentName: json['student_name'] as String?,
      studentId: json['student_id'] as int?,
      categoryName: (json['category_name'] as List?)
          ?.map((e) => e.toString())
          .toList(),
      answersCount: json['answers_count'] as int?,
      attachmentUrl: json['attachment_url'] as String?,
      fileType: json['file_type'] as String?,
      isBookmarked: json['is_bookmarked']??false,
      postedAt: json['posted_at'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'student_name': studentName,
      'student_id': studentId,
      'category_name': categoryName,
      'answers_count': answersCount.toString(),
      'attachment_url': attachmentUrl,
      'file_type': fileType,
      'posted_at': postedAt,
      'is_bookmarked': isBookmarked,
    };
  }
}

class MyQuestionResponse {
  final String status;
  final List<MyQuestionModel> data;

  MyQuestionResponse({
    required this.status,
    required this.data,
  });

  factory MyQuestionResponse.fromJson(Map<String, dynamic> json) {
    return MyQuestionResponse(
      status: json['status']?.toString() ?? '',
      data: (json['data'] as List<dynamic>? ?? [])
          .map((e) => MyQuestionModel.fromJson(e))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'status': status,
      'data': data.map((e) => e.toJson()).toList(),
    };
  }
}

class MyQuestionModel {
  final int id;
  final int studentId;
  final String title;
  final String description;
  final List<String> categoryId;
  final String createdAt;
  final String updatedAt;
  final int answerCount;

  MyQuestionModel({
    required this.id,
    required this.studentId,
    required this.title,
    required this.description,
    required this.categoryId,
    required this.createdAt,
    required this.updatedAt,
    required this.answerCount,
  });

  factory MyQuestionModel.fromJson(Map<String, dynamic> json) {
    return MyQuestionModel(
      id: json['id'] ?? 0,
      studentId: json['student_id'] ?? 0,
      title: json['title']?.toString() ?? '',
      description: json['description']?.toString() ?? '',
      categoryId: (json['category_id'] as List<dynamic>? ?? [])
          .map((e) => e.toString())
          .toList(),
      createdAt: json['created_at']?.toString() ?? '',
      updatedAt: json['posted_at']?.toString() ?? '',
      answerCount: json['answer_count'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'student_id': studentId,
      'title': title,
      'description': description,
      'category_id': categoryId,
      'created_at': createdAt,
      'updated_at': updatedAt,
      'answer_count': answerCount,
    };
  }
}
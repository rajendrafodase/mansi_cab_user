class QuestionDetailResponse {
  final String status;
  final QuestionDetail data;

  QuestionDetailResponse({required this.status, required this.data});

  factory QuestionDetailResponse.fromJson(Map<String, dynamic> json) {
    return QuestionDetailResponse(
      status: json['status'] as String? ?? '',
      data: QuestionDetail.fromJson(json['data'] as Map<String, dynamic>? ?? {}),
    );
  }
}

class QuestionDetail {
  final int id;
  final int studentId;
  final String title;
  final String description;
  final List<String> categoryId;
  final String createdAt;
  final String updatedAt;
  final String studentName;
  final List<String> categoryName;
  final int answersCount;
  final List<String> taggedTeacherIds;
  final String? attachmentUrl;
  final String? fileType;
  final bool isBookmarked;
  final String postedAt;
  final List<Answer> answers;

  QuestionDetail({
    required this.id,
    required this.studentId,
    required this.title,
    required this.description,
    required this.categoryId,
    required this.createdAt,
    required this.updatedAt,
    required this.studentName,
    required this.categoryName,
    required this.answersCount,
    required this.taggedTeacherIds,
    this.attachmentUrl,
    this.fileType,
    required this.isBookmarked,
    required this.postedAt,
    required this.answers,
  });

  factory QuestionDetail.fromJson(Map<String, dynamic> json) {
    return QuestionDetail(
      id: json['id'] as int? ?? 0,
      studentId: json['student_id'] as int? ?? 0,
      title: json['title'] as String? ?? '',
      description: json['description'] as String? ?? '',
      categoryId: (json['category_id'] as List<dynamic>?)
          ?.map((e) => e.toString())
          .toList() ??
          [],
      createdAt: json['created_at'] as String? ?? '',
      updatedAt: json['updated_at'] as String? ?? '',
      studentName: json['student_name'] as String? ?? '',
      categoryName: (json['category_name'] as List<dynamic>?)
          ?.map((e) => e.toString())
          .toList() ??
          [],
      answersCount: json['answers_count'] as int? ?? 0,
      taggedTeacherIds: (json['tagged_teacher_ids'] as List<dynamic>?)
          ?.map((e) => e.toString())
          .toList() ??
          [],
      attachmentUrl: json['attachment_url'] as String?,
      fileType: json['file_type'] as String?,
      isBookmarked: json['is_bookmarked'] as bool? ?? false,
      postedAt: json['posted_at'] as String? ?? '',
      answers: (json['answers'] as List<dynamic>?)
          ?.map((e) => Answer.fromJson(e as Map<String, dynamic>))
          .toList() ??
          [],
    );
  }
}

class Answer {
  final int id;
  final String answerText;
  final String createdAt;
  final String teacherName;
  final int teacherId;
  final List<AnswerAttachment> attachments;
  final String postedAt;

  Answer({
    required this.id,
    required this.answerText,
    required this.createdAt,
    required this.teacherName,
    required this.teacherId,
    required this.attachments,
    required this.postedAt,
  });

  factory Answer.fromJson(Map<String, dynamic> json) {
    return Answer(
      id: json['id'] as int? ?? 0,
      answerText: json['answer_text'] as String? ?? '',
      createdAt: json['created_at'] as String? ?? '',
      teacherName: (json['teacher_name'] as String? ?? '').trim(),
      teacherId: json['teacher_id'] as int? ?? 0,
      attachments: (json['attachments'] as List<dynamic>?)
          ?.map((e) => AnswerAttachment.fromJson(e as Map<String, dynamic>))
          .toList() ??
          [],
      postedAt: json['posted_at'] as String? ?? '',
    );
  }
}

class AnswerAttachment {
  final String? fileUrl;
  final String? fileName;
  final String? fileType;

  AnswerAttachment({this.fileUrl, this.fileName, this.fileType});

  factory AnswerAttachment.fromJson(Map<String, dynamic> json) {
    return AnswerAttachment(
      fileUrl: json['file_url'] as String?,
      fileName: json['file_name'] as String?,
      fileType: json['file_type'] as String?,
    );
  }

  bool get hasAttachment => fileUrl != null && fileUrl!.isNotEmpty;
}
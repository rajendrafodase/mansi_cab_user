class StudyResourceResponse {
  final String status;
  final List<StudyResource> data;

  StudyResourceResponse({required this.status, required this.data});

  factory StudyResourceResponse.fromJson(Map<String, dynamic> json) {
    return StudyResourceResponse(
      status: json['status'] as String? ?? '',
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => StudyResource.fromJson(e as Map<String, dynamic>))
          .toList() ??
          [],
    );
  }
}

class StudyResource {
  final int id;
  final int teacherId;
  final String title;
  final String description;
  final String subject;
  final String fileType;
  final String fileUrl;
  final String thumbnailUrl;
  final bool isPremium;
  final double price;
  final bool isActive;
  final String createdAt;
  final String updatedAt;
  final String firstName;
  final String lastName;
  final bool isPurchased;
  final List<String> categoryNames;
  final List<String> categoryId;


  StudyResource({
    required this.id,
    required this.teacherId,
    required this.title,
    required this.description,
    required this.subject,
    required this.fileType,
    required this.fileUrl,
    required this.thumbnailUrl,
    required this.isPremium,
    required this.price,
    required this.isActive,
    required this.createdAt,
    required this.updatedAt,
    required this.firstName,
    required this.lastName,
    required this.isPurchased,
    required this.categoryNames,
    required this.categoryId,
  });

  factory StudyResource.fromJson(Map<String, dynamic> json) {
    return StudyResource(
      id: json['id'] as int? ?? 0,
      teacherId: json['teacher_id'] as int? ?? 0,
      title: json['title'] as String? ?? '',
      description: json['description'] as String? ?? '',
      subject: json['subject'] as String? ?? '',
      fileType: json['file_type'] as String? ?? '',
      fileUrl: json['file_url'] as String? ?? '',
      thumbnailUrl: json['thumbnail_url'] as String? ?? '',
      isPremium: (json['is_premium'] as int? ?? 0) == 1,
      price: double.tryParse(json['price']?.toString() ?? '') ?? 0.0,
      isActive: (json['is_active'] as int? ?? 0) == 1,
      createdAt: json['created_at'] as String? ?? '',
      updatedAt: json['updated_at'] as String? ?? '',
      firstName: json['first_name'] as String? ?? '',
      lastName: json['last_name'] as String? ?? '',
      isPurchased: json['isPurchased'] ?? false,
      categoryNames: (json['category_names'] as List<dynamic>?)
          ?.map((e) => e.toString())
          .toList() ??
          [],
      categoryId: (json['category_id'] as List<dynamic>?)
          ?.map((e) => e.toString())
          .toList() ??
          [],
    );
  }

  /// Convenience getter for display
  String get teacherFullName => "$firstName $lastName".trim();
}
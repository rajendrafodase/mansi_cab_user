class VideoModel {
  final int id;
  final int teacherId;
  final String videoId;
  final String title;
  final String description;
  final String mediaType;
  final String mediaUrl;
  final String thumbnailUrl;
  final List<String> categoryIds;
  final List<String> categoryNames;
  final bool isActive;
  final String createdAt;
  final String updatedAt;
  final String teacherName;

  VideoModel({
    required this.id,
    required this.teacherId,
    required this.videoId,
    required this.title,
    required this.description,
    required this.mediaType,
    required this.mediaUrl,
    required this.thumbnailUrl,
    required this.categoryIds,
    required this.categoryNames,
    required this.isActive,
    required this.createdAt,
    required this.updatedAt,
    required this.teacherName,
  });

  factory VideoModel.fromJson(Map<String, dynamic> json) {
    return VideoModel(
      id: json["id"] ?? 0,
      teacherId: json["teacher_id"] ?? 0,
      videoId: json["video_id"] ?? "",
      title: json["title"] ?? "",
      description: json["description"] ?? "",
      mediaType: json["media_type"] ?? "",
      mediaUrl: json["media_url"] ?? "",
      thumbnailUrl: json["thumbnail_url"] ?? "",
      categoryIds: List<String>.from(json["category_ids"] ?? []),
      categoryNames: List<String>.from(json["category_names"] ?? []),
      isActive: (json["is_active"] ?? 0) == 1,
      createdAt: json["created_at"] ?? "",
      updatedAt: json["updated_at"] ?? "",
      teacherName: json["teacher_name"] ?? "",
    );
  }
}
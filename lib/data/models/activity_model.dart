class ActivityModel {
  final int teacherId;
  final String activityId;
  final String title;
  final String posterUrl;
  final String dateRange;
  final String mode;
  final String descriptionSnippet;
  final double price;
  final String enrollmentStatus;
  final String startDateTime;
  final String endDateTime;
  final String type;
  final String location;
  final List<String> categoryId;
  final bool isEnrolled;

  ActivityModel({
    required this.teacherId,
    required this.activityId,
    required this.title,
    required this.posterUrl,
    required this.dateRange,
    required this.mode,
    required this.descriptionSnippet,
    required this.price,
    required this.enrollmentStatus,
    required this.type,
    required this.startDateTime,
    required this.endDateTime,
    required this.location,
    required this.categoryId,
    required this.isEnrolled,
  });

  factory ActivityModel.fromJson(Map<String, dynamic> json) {
    return ActivityModel(
      teacherId: json["teacher_id"] ?? 0,
      activityId: json["activity_id"] ?? "",
      title: json["title"] ?? "",
      posterUrl: json["poster_url"] ?? "",
      dateRange: json["date_range"] ?? "",
      mode: json["mode"] ?? "",
      descriptionSnippet: json["description_snippet"] ?? "",
      price: double.tryParse(json["price"].toString()) ?? 0,
      enrollmentStatus: json["enrollment_status"] ?? "",
      startDateTime: json["start_date_time"] ?? "",
      endDateTime: json["end_date_time"] ?? "",
      type: json["type"] ?? "",
      location: json["location"] ?? "",
      isEnrolled: json["isEnrolled"] ?? false,
      categoryId: (json['category_ids'] as List<dynamic>?)
          ?.map((e) => e.toString())
          .toList() ??
          [],
    );
  }
}
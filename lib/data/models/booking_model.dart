class BookingModel {
  final int id;
  final int studentId;
  final int teacherId;
  final String sessionDate;
  final String startTime;
  final String endTime;
  final String subjectTopic;
  final String status;
  final String meetingLink;
  final String createdAt;
  final String updatedAt;
  final String teacherName;
  final String? teacherProfileImage;

  BookingModel({
    required this.id,
    required this.studentId,
    required this.teacherId,
    required this.sessionDate,
    required this.startTime,
    required this.endTime,
    required this.subjectTopic,
    required this.status,
    required this.meetingLink,
    required this.createdAt,
    required this.updatedAt,
    required this.teacherName,
    this.teacherProfileImage,
  });

  factory BookingModel.fromJson(Map<String, dynamic> json) {
    return BookingModel(
      id: json["id"] ?? 0,
      studentId: json["student_id"] ?? 0,
      teacherId: json["teacher_id"] ?? 0,
      sessionDate: json["session_date"] ?? "",
      startTime: json["start_time"] ?? "",
      endTime: json["end_time"] ?? "",
      subjectTopic: json["subject_topic"] ?? "",
      status: json["status"] ?? "",
      meetingLink: json["meeting_link"] ?? "",
      createdAt: json["created_at"] ?? "",
      updatedAt: json["updated_at"] ?? "",
      teacherName: json["teacher_name"] ?? "",
      teacherProfileImage: json["teacher_profile_image"],
    );
  }
}
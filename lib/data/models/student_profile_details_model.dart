import 'dart:convert';

class StudentProfileDetailsModel {
  final int id;
  final String email;
  final String phone;
  final String firstName;
  final String lastName;
  final String role;
  final String createdAt;
  final int userId;
  final String bio;
  final String academicLevel;
  final List<StudyInterestModel> studyInterests;
  final String profileImageUrl;
  final String updatedAt;
  final StudentStatsModel stats;

  StudentProfileDetailsModel({
    required this.id,
    required this.email,
    required this.phone,
    required this.firstName,
    required this.lastName,
    required this.role,
    required this.createdAt,
    required this.userId,
    required this.bio,
    required this.academicLevel,
    required this.studyInterests,
    required this.profileImageUrl,
    required this.updatedAt,
    required this.stats,
  });

  factory StudentProfileDetailsModel.fromJson(
      Map<String, dynamic> json,
      ) {
    return StudentProfileDetailsModel(
      id: int.tryParse(json['id']?.toString() ?? '') ?? 0,
      email: json['email']?.toString() ?? '',
      phone: json['phone']?.toString() ?? '',
      firstName: json['first_name']?.toString() ?? '',
      lastName: json['last_name']?.toString() ?? '',
      role: json['role']?.toString() ?? '',
      createdAt: json['created_at']?.toString() ?? '',
      userId: int.tryParse(json['user_id']?.toString() ?? '') ?? 0,
      bio: json['bio']?.toString() ?? '',
      academicLevel: json['academic_level']?.toString() ?? '',
      studyInterests: (json['study_interests'] as List? ?? [])
          .map(
            (item) => StudyInterestModel.fromJson(
          Map<String, dynamic>.from(item),
        ),
      )
          .toList(),
      profileImageUrl:
      json['profile_image_url']?.toString() ?? '',
      updatedAt: json['updated_at']?.toString() ?? '',
      stats: StudentStatsModel.fromJson(
        json['stats'] is Map
            ? Map<String, dynamic>.from(json['stats'])
            : {},
      ),
    );
  }

}

class StudyInterestModel {
  final int id;
  final String name;

  StudyInterestModel({
    required this.id,
    required this.name,
  });

  factory StudyInterestModel.fromJson(
      Map<String, dynamic> json,
      ) {
    return StudyInterestModel(
      id: int.tryParse(
        json['id']?.toString() ?? '',
      ) ??
          0,
      name: json['name']?.toString() ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
    };
  }
}

class StudentStatsModel {
  final int questionsAsked;
  final int resourcesBookmarked;
  final int sessionsDone;
  final int activitiesEnrolled;

  StudentStatsModel({
    required this.questionsAsked,
    required this.resourcesBookmarked,
    required this.sessionsDone,
    required this.activitiesEnrolled,
  });

  factory StudentStatsModel.fromJson(
      Map<String, dynamic> json,
      ) {
    return StudentStatsModel(
      questionsAsked:
      int.tryParse(
        json['questions_asked']?.toString() ?? '',
      ) ??
          0,

      resourcesBookmarked:
      int.tryParse(
        json['resources_bookmarked']?.toString() ?? '',
      ) ??
          0,

      sessionsDone:
      int.tryParse(
        json['sessions_done']?.toString() ?? '',
      ) ??
          0,

      activitiesEnrolled:
      int.tryParse(
        json['activities_enrolled']?.toString() ?? '',
      ) ??
          0,
    );
  }
}
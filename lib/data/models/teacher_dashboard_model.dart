class TeacherDashboardModel {
  final String status;
  final TeacherDashboardData data;

  TeacherDashboardModel({
    required this.status,
    required this.data,
  });

  factory TeacherDashboardModel.fromJson(Map<String, dynamic> json) {
    return TeacherDashboardModel(
      status: json['status']?.toString() ?? '',
      data: TeacherDashboardData.fromJson(
        json['data'] is Map<String, dynamic>
            ? json['data'] as Map<String, dynamic>
            : {},
      ),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'status': status,
      'data': data.toJson(),
    };
  }
}

class TeacherDashboardData {
  final TeacherProfile profile;
  final TeacherStats stats;
  final List<TodaysSchedule> todaysSchedule;
  final List<PendingQuestion> pendingQuestions;
  final List<dynamic> pendingStudentList;

  TeacherDashboardData({
    required this.profile,
    required this.stats,
    required this.todaysSchedule,
    required this.pendingQuestions,
    required this.pendingStudentList,
  });

  factory TeacherDashboardData.fromJson(Map<String, dynamic> json) {
    return TeacherDashboardData(
      profile: TeacherProfile.fromJson(
        json['profile'] is Map<String, dynamic>
            ? json['profile'] as Map<String, dynamic>
            : {},
      ),
      stats: TeacherStats.fromJson(
        json['stats'] is Map<String, dynamic>
            ? json['stats'] as Map<String, dynamic>
            : {},
      ),
      todaysSchedule: json['todays_schedule'] is List
          ? (json['todays_schedule'] as List)
          .map(
            (e) => TodaysSchedule.fromJson(
          e is Map<String, dynamic> ? e : {},
        ),
      )
          .toList()
          : [],
      pendingQuestions: json['pending_questions'] is List
          ? (json['pending_questions'] as List)
          .map(
            (e) => PendingQuestion.fromJson(
          e is Map<String, dynamic> ? e : {},
        ),
      )
          .toList()
          : [],
      pendingStudentList: json['pending_student_list'] is List
          ? json['pending_student_list'] as List
          : [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'profile': profile.toJson(),
      'stats': stats.toJson(),
      'todays_schedule':
      todaysSchedule.map((e) => e.toJson()).toList(),
      'pending_questions':
      pendingQuestions.map((e) => e.toJson()).toList(),
      'pending_student_list': pendingStudentList,
    };
  }
}

class TeacherProfile {
  final String firstName;
  final String lastName;
  final String profileImageUrl;
  final String professionalBio;
  final List<StudyInterest> studyInterests;

  TeacherProfile({
    required this.firstName,
    required this.lastName,
    required this.profileImageUrl,
    required this.professionalBio,
    required this.studyInterests,
  });

  factory TeacherProfile.fromJson(Map<String, dynamic> json) {
    return TeacherProfile(
      firstName: json['first_name']?.toString() ?? '',
      lastName: json['last_name']?.toString() ?? '',
      profileImageUrl: json['profile_image_url']?.toString() ?? '',
      professionalBio: json['professional_bio']?.toString() ?? '',
      studyInterests: json['study_interests'] is List
          ? (json['study_interests'] as List)
          .map(
            (e) => StudyInterest.fromJson(
          e is Map<String, dynamic> ? e : {},
        ),
      )
          .toList()
          : [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'first_name': firstName,
      'last_name': lastName,
      'profile_image_url': profileImageUrl,
      'professional_bio': professionalBio,
      'study_interests':
      studyInterests.map((e) => e.toJson()).toList(),
    };
  }
}

class StudyInterest {
  final int id;
  final String name;

  StudyInterest({
    required this.id,
    required this.name,
  });

  factory StudyInterest.fromJson(Map<String, dynamic> json) {
    return StudyInterest(
      id: int.tryParse(json['id']?.toString() ?? '') ?? 0,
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

class TeacherStats {
  final int questionsAnswered;
  final int resourcesAdded;
  final int sessionsDone;
  final int activitiesCreated;

  TeacherStats({
    required this.questionsAnswered,
    required this.resourcesAdded,
    required this.sessionsDone,
    required this.activitiesCreated,
  });

  factory TeacherStats.fromJson(Map<String, dynamic> json) {
    return TeacherStats(
      questionsAnswered:
      int.tryParse(json['questions_answered']?.toString() ?? '') ?? 0,
      resourcesAdded:
      int.tryParse(json['resources_added']?.toString() ?? '') ?? 0,
      sessionsDone:
      int.tryParse(json['sessions_done']?.toString() ?? '') ?? 0,
      activitiesCreated:
      int.tryParse(json['activities_created']?.toString() ?? '') ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'questions_answered': questionsAnswered,
      'resources_added': resourcesAdded,
      'sessions_done': sessionsDone,
      'activities_created': activitiesCreated,
    };
  }
}

class PendingQuestion {
  final int id;
  final String title;
  final String createdAt;
  final List<String> categoryId;
  final String studentName;
  final int isAnsweredByMe;

  PendingQuestion({
    required this.id,
    required this.title,
    required this.createdAt,
    required this.categoryId,
    required this.studentName,
    required this.isAnsweredByMe,
  });

  factory PendingQuestion.fromJson(Map<String, dynamic> json) {
    return PendingQuestion(
      id: int.tryParse(json['id']?.toString() ?? '') ?? 0,
      title: json['title']?.toString() ?? '',
      createdAt: json['created_at']?.toString() ?? '',
      categoryId: json['category_id'] is List
          ? (json['category_id'] as List)
          .map((e) => e.toString())
          .toList()
          : [],
      studentName: json['student_name']?.toString() ?? '',
      isAnsweredByMe:
      int.tryParse(json['is_answered_by_me']?.toString() ?? '') ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'created_at': createdAt,
      'category_id': categoryId,
      'student_name': studentName,
      'is_answered_by_me': isAnsweredByMe,
    };
  }
}


class TodaysSchedule {
  final int id;
  final String startTime;
  final String endTime;
  final String subjectTopic;
  final String studentName;

  TodaysSchedule({
    required this.id,
    required this.startTime,
    required this.endTime,
    required this.subjectTopic,
    required this.studentName,

  });

  factory TodaysSchedule.fromJson(Map<String, dynamic> json) {
    return TodaysSchedule(
      id: int.tryParse(json['id']?.toString() ?? '') ?? 0,
      startTime: json['start_time']?.toString() ?? '',
      endTime: json['end_time']?.toString() ?? '',
      subjectTopic: json['subject_topic']?.toString() ?? '',
      studentName: json['student_name']?.toString() ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'start_time': startTime,
      'end_time': endTime,
      'subject_topic': subjectTopic,
      'student_name': studentName,

    };
  }
}

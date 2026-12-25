class StudentProfileModel {
  final String status;
  final StudentDashboardModel data;

  StudentProfileModel({
    required this.status,
    required this.data,
  });

  factory StudentProfileModel.fromJson(Map<String, dynamic> json) {
    return StudentProfileModel(
      status: json['status'] ?? '',
      data: StudentDashboardModel.fromJson(json['data'] ?? {}),
    );
  }

  Map<String, dynamic> toJson() => {
    'status': status,
    'data': data.toJson(),
  };
}

class StudentDashboardModel {
  final StudentProfile profile;
  final StudentStats stats;
  final List<dynamic> upcomingSessions;
  final List<RecentQuestion> recentQuestions;
  final List<SavedQuestion> savedQuestions;
  final List<EnrolledActivities> enrolledActivities;

  StudentDashboardModel({
    required this.profile,
    required this.stats,
    required this.upcomingSessions,
    required this.recentQuestions,
    required this.savedQuestions,
    required this.enrolledActivities,
  });

  factory StudentDashboardModel.fromJson(Map<String, dynamic> json) {
    return StudentDashboardModel(
      profile: StudentProfile.fromJson(json['profile'] ?? {}),
      stats: StudentStats.fromJson(json['stats'] ?? {}),
      upcomingSessions: List<dynamic>.from(json['upcoming_sessions'] ?? []),
      recentQuestions: (json['recent_questions'] as List? ?? [])
          .map((e) => RecentQuestion.fromJson(e))
          .toList(),
      savedQuestions: (json['saved_questions'] as List? ?? [])
          .map((e) => SavedQuestion.fromJson(e))
          .toList(),
      enrolledActivities: (json['enrolled_activities'] as List? ?? [])
          .map((e) => EnrolledActivities.fromJson(e))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() => {
    'profile': profile.toJson(),
    'stats': stats.toJson(),
    'upcoming_sessions': upcomingSessions,
    'recent_questions':
    recentQuestions.map((e) => e.toJson()).toList(),
    'saved_questions':
    savedQuestions.map((e) => e.toJson()).toList(),
    'enrolled_activities': enrolledActivities,
  };
}

class StudentProfile {
  final String firstName;
  final String lastName;
  final String profileImageUrl;
  final String bio;
  final List<StudyInterest> studyInterests;

  StudentProfile({
    required this.firstName,
    required this.lastName,
    required this.profileImageUrl,
    required this.bio,
    required this.studyInterests,
  });

  factory StudentProfile.fromJson(Map<String, dynamic> json) {
    return StudentProfile(
      firstName: json['first_name'] ?? '',
      lastName: json['last_name'] ?? '',
      profileImageUrl: json['profile_image_url'] ?? '',
      bio: json['bio'] ?? '',
      studyInterests: (json['study_interests'] as List? ?? [])
          .map((e) => StudyInterest.fromJson(e))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() => {
    'first_name': firstName,
    'last_name': lastName,
    'profile_image_url': profileImageUrl,
    'bio': bio,
    'study_interests':
    studyInterests.map((e) => e.toJson()).toList(),
  };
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
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
  };
}

class StudentStats {
  final int questionsAsked;
  final int questionsSaved;
  final int sessionsDone;
  final int activitiesEnrolled;

  StudentStats({
    required this.questionsAsked,
    required this.questionsSaved,
    required this.sessionsDone,
    required this.activitiesEnrolled,
  });

  factory StudentStats.fromJson(Map<String, dynamic> json) {
    return StudentStats(
      questionsAsked: json['questions_asked'] ?? 0,
      questionsSaved: json['questions_saved'] ?? 0,
      sessionsDone: json['sessions_done'] ?? 0,
      activitiesEnrolled: json['activities_enrolled'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() => {
    'questions_asked': questionsAsked,
    'questions_saved': questionsSaved,
    'sessions_done': sessionsDone,
    'activities_enrolled': activitiesEnrolled,
  };
}

class RecentQuestion {
  final int id;
  final String title;
  final String createdAt;
  final List<String> categoryId;
  final int answerCount;

  RecentQuestion({
    required this.id,
    required this.title,
    required this.createdAt,
    required this.categoryId,
    required this.answerCount,
  });

  factory RecentQuestion.fromJson(Map<String, dynamic> json) {
    return RecentQuestion(
      id: json['id'] ?? 0,
      title: json['title'] ?? '',
      createdAt: json['created_at'] ?? '',
      categoryId: (json['category_id'] as List? ?? [])
          .map((e) => e.toString())
          .toList(),
      answerCount: json['answer_count'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'title': title,
    'created_at': createdAt,
    'category_id': categoryId,
    'answer_count': answerCount,
  };
}

class SavedQuestion {
  final int id;
  final String title;
  final String description;
  final List<String> categoryId;
  final String postedAt;
  final String studentName;
  final List<String> categoryNames;

  SavedQuestion({
    required this.id,
    required this.title,
    required this.description,
    required this.categoryId,
    required this.postedAt,
    required this.studentName,
    required this.categoryNames,
  });

  factory SavedQuestion.fromJson(Map<String, dynamic> json) {
    return SavedQuestion(
      id: json['id'] ?? 0,
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      categoryId: (json['category_id'] as List? ?? [])
          .map((e) => e.toString())
          .toList(),
      postedAt: json['posted_at'] ?? '',
      studentName: json['student_name'] ?? '',
      categoryNames: (json['category_names'] as List? ?? [])
          .map((e) => e.toString())
          .toList(),
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'title': title,
    'description': description,
    'category_id': categoryId,
    'posted_at': postedAt,
    'student_name': studentName,
    'category_names': categoryNames,
  };
}


class EnrolledActivities {
  final int id;
  final String title;
  final String startTime;
  final String mode;
  final String type;

  EnrolledActivities({
    required this.id,
    required this.title,
    required this.startTime,
    required this.mode,
    required this.type,
  });

  factory EnrolledActivities.fromJson(Map<String, dynamic> json) {
    return EnrolledActivities(
      id: json['id'] ?? 0,
      title: json['title'] ?? '',
      startTime: json['start_date_time'] ?? '',
      mode: json['mode'] ?? '',
      type: json['type'] ?? '',
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'title': title,
    'start_date_time': startTime,
    'mode': mode,
    'type': type,

  };
}
class ApiEndpoint {
  static ApiEndpoint? _instance;

  static ApiEndpoint get instance {
    if (_instance != null) return _instance!;
    _instance = ApiEndpoint._init();
    return _instance!;
  }

  ApiEndpoint._init();

  final String imagePrefix="Q&A_App";

  static final String pathUrl = 'api';

  final register = "$pathUrl/register.php";

  final login = "$pathUrl/login.php";
  final refreshToken  = "$pathUrl/refresh_token.php";
  final getAllInterestCategory = "$pathUrl/categories.php";

  final otpVerify = "$pathUrl/verify_otp.php";
  final forgotPassword = "$pathUrl/forgot_password.php";
  final resetPassword = "$pathUrl/reset_password.php";
  final getAllQuestion = "$pathUrl/questions.php";
  final getSingleQuestion = "$pathUrl/questions.php"; //get single / popular question
  final bookMarkQuestion = "$pathUrl/bookmark_question.php";
  final addAnswer = "$pathUrl/answers.php";
  final studyResources = "$pathUrl/study_resources.php"; //add and List
  final getActivity = "$pathUrl/activities.php"; //add / List/delete
  final getVideo = "$pathUrl/videos.php"; //add / List/delete
  final addQuestion = "$pathUrl/questions.php"; //add
  final deleteQuestion = "$pathUrl/questions.php"; //delete
  final getTeacherList = "$pathUrl/users.php"; //teacher list
  final getTeacherProfile = "$pathUrl/profile.php"; //teacher list
  final getTeacherAvailability = "$pathUrl/teacher_availability.php"; //List
  final addBooking = "$pathUrl/bookings.php"; //add,post
  final bookings = "$pathUrl/bookings.php"; //list
  final pendingQuestion = "$pathUrl/dashboard.php"; //list pending question for teacher
  final studentProfile = "$pathUrl/dashboard.php"; //list pending question for teacher
  final uploadProfile = "$pathUrl/profile.php"; //teacher student profile image
  final getKeys = "$pathUrl/get_PG_keys.php"; //payment keys
  final getOrderId = "$pathUrl/payments.php"; //payment order id
  final teacherEarnings = "$pathUrl/teacher_earnings.php"; //payment order id
  final getAllEarnings = "$pathUrl/teacher_transactions.php"; //payment order id
  final accountDelete = "https://leargn.com/account-deletion"; //delete account

}

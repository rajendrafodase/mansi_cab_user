class PreferenceConstants {
  static PreferenceConstants? _instance;

  static PreferenceConstants get instance {
    if (_instance != null) return _instance!;
    _instance = PreferenceConstants._init();
    return _instance!;
  }

  PreferenceConstants._init();

  final SECURE_PREF_KEY = 'sethi_app';
  String isMPINSet = 'is_mpin_set';
  String userId = 'userid';//teacher /student
  String userName = 'userName';
  String userStatus = 'userStatus';
  String userProfile = 'userProfile';
  String userEmail = 'userEmail';
  String loginType = 'loginType';
  String driverId = 'driverId';
  String userToken = 'userToken';
  String userRefreshToken = 'refreshToken';
  String biometricEnable = 'false';
  String currentOrderId = '123456';
  String direction = 'direction';
  String currentSpeedKmh = 'currentSp';
  String twoFactorEnabled = 'two_factor_enabled';
}

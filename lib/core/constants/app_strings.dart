
class ApplicationStrings {
  static ApplicationStrings? _instance;

  static ApplicationStrings get instance {
    if (_instance != null) return _instance!;
    _instance = ApplicationStrings._init();
    return _instance!;
  }

  ApplicationStrings._init();

}

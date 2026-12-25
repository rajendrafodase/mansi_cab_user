import 'package:encrypt_shared_preferences/provider.dart';
import 'encrypt_preference.dart';
import 'package:mansi_cab_user/gt_export.dart';

class SecurePreferences {
  static SecurePreferences? _instance;

  late EncryptedSharedPreferences preferences;

  static SecurePreferences get instance {
    if (_instance != null) return _instance!;
    _instance = SecurePreferences._init();
    return _instance!;
  }

  SecurePreferences._init();

  static void resetInstance(SecurePreferences mockInstance) {
    _instance = mockInstance;
  }

  Future<EncryptedSharedPreferences> initPreferences() async {
    final key = PreferenceConstants.instance.SECURE_PREF_KEY;
    await EncryptedSharedPreferences.initialize(
      key,
      encryptor: CustomEncryptor(),
    );
    var sharedPref = EncryptedSharedPreferences.getInstance();
    preferences = sharedPref;
    return preferences;
  }
}

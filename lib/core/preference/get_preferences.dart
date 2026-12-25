import "package:mansi_cab_user/gt_export.dart";

bool getMPinSet() {
  return SecurePreferences.instance.preferences.getBoolean(
        PreferenceConstants.instance.isMPINSet,
      ) ??
      false;
}

String getUserEmail() {
  return SecurePreferences.instance.preferences.getString(
        PreferenceConstants.instance.userEmail,
      ) ??
      '';
}

String getUserId() {
  return SecurePreferences.instance.preferences.getString(
        PreferenceConstants.instance.userId,
      ) ??
      '';
}

String getUserStatus() {
  return SecurePreferences.instance.preferences.getString(
        PreferenceConstants.instance.userStatus,
      ) ??
      '';
}

String getUserProfile() {
  return SecurePreferences.instance.preferences.getString(
        PreferenceConstants.instance.userProfile,
      ) ??
      '';
}

String getOrderId() {
  return SecurePreferences.instance.preferences.getString(
        PreferenceConstants.instance.currentOrderId,
      ) ??
      '';
}

String getLoginType() {
  return SecurePreferences.instance.preferences.getString(
        PreferenceConstants.instance.loginType,
      ) ??
      '';
}

bool getTwoFactor() {
  return SecurePreferences.instance.preferences.getBoolean(
        PreferenceConstants.instance.twoFactorEnabled,
      ) ??
      false;
}

String getUserToken() {
  return SecurePreferences.instance.preferences.getString(
        PreferenceConstants.instance.userToken,
      ) ??
      '';
}

String getRefreshToken() {
  return SecurePreferences.instance.preferences.getString(
        PreferenceConstants.instance.userRefreshToken,
      ) ??
      '';
}

bool getBiometricStatus() {
  return SecurePreferences.instance.preferences.getBool(
        PreferenceConstants.instance.biometricEnable,
      ) ??
      false;
}

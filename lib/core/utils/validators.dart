class GTValidators {
  GTValidators._();

  static bool validateLoginID(String value) {
    if (value.trim().isEmpty || GTRegex.loginIDRegex.hasMatch(value)) {
      return false;
    }
    return true;
  }

  static bool validateLoginPassword(String value) {
    if (value.trim().isEmpty) {
      return false;
    }

    return true;
  }

  static bool validateDebitCard(String value) {
    if (value.trim().isEmpty || value.trim().length < 15) return false;
    return true;
  }

  static bool validateAccountNumber(String value) {
    if (value.trim().isEmpty || value.trim().length != 14) return false;
    return true;
  }

  static bool validateMobileNumber(String value) {
    if (value.trim().isEmpty || value.trim().length != 10) return false;
    return true;
  }
}

class GTRegex {
  GTRegex._();

  static final loginIDRegex = RegExp(r'^[a-z0-9A-Z.\s]*$');
  // At least 8 chars, one uppercase, one lowercase, one number, one special char

  static final loginPasswordRegex = RegExp(
    r'''^(?=.*[A-Z])(?=.*[a-z])(?=.*[0-9])(?=.*[!"@#$%&'()*+,\-./]).{8,}$''',
  );

  static final loginEmailRegex = RegExp(
    r'^[A-Za-z0-9.!#$%&''*+/=?^_`{|}~-]+@[A-Za-z0-9-]+(\.[A-Za-z0-9-]+)+\$',);
  static final loginMobileRegex = RegExp(r'^(?:\+91)?[6-9]\d{9}$');
}

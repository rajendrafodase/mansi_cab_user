import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';

class GTProgressDialog {
  late BuildContext _context;

  bool isDisplayed = false;

  static GTProgressDialog? _instance;

  static GTProgressDialog get instance {
    if (_instance != null) return _instance!;

    _instance = GTProgressDialog._init();
    return _instance!;
  }

  GTProgressDialog._init();

  showProgressDialog(
    BuildContext context, {
    String text = 'Loading...',
    isCancellable = false,
  }) {
    if (isDisplayed) return;
    isDisplayed = true;
    EasyLoading.show(dismissOnTap: false);
  }

  hideProgressDialog() {
    if (isDisplayed) {
      isDisplayed = false;
      EasyLoading.dismiss();
    }
  }
}

import 'package:flutter/material.dart';

void hideKeyBoard(BuildContext context) {
  FocusScopeNode currentFocus = FocusScope.of(context);
  if (!currentFocus.hasPrimaryFocus) {
    currentFocus.focusedChild?.unfocus();
  }
}

void hideKeyBoardGlobally() {
  FocusManager.instance.primaryFocus?.unfocus();
}

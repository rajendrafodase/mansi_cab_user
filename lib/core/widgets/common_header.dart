import 'package:flutter/material.dart';
import 'package:mansi_cab_user/gt_export.dart';

class AppBarBack extends StatelessWidget implements PreferredSizeWidget {
  final String? title;

  const AppBarBack({super.key, required this.title});

  @override
  Size get preferredSize => const Size.fromHeight(50);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leadingWidth: 35, // default is 56, reduce it
        titleSpacing: 0,
        title: GTText(
          text: title,
          fontSize: GTSize.fontSize14,
          fontWeight: FontWeight.w500,
          fontFamily: GTFont.fontMedium,
          textColor: GTColor.white,
        ),
        backgroundColor: GTColor.primary,
        leading: IconButton(
          padding: EdgeInsets.zero,
          constraints: const BoxConstraints(),
          icon: const Icon(Icons.arrow_back, color: GTColor.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),
    );
  }
}

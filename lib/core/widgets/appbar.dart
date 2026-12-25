import 'package:flutter/material.dart';
import 'package:mansi_cab_user/gt_export.dart';

class AppBars extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final bool showBackButton;
  final bool showSearchIcon;
  final bool showNotificationIcon;
  final bool makeCall;
  final bool showEdit;
  final VoidCallback? onBackPress;
  final VoidCallback? onSearchPress;
  final VoidCallback? onNotificationPress;
  final VoidCallback? onCallPress;
  final VoidCallback? onEditPress;

  const AppBars({
    super.key,
    required this.title,
    this.showBackButton = false,
    this.showSearchIcon = false,
    this.showNotificationIcon = false,
    this.makeCall = false,
    this.showEdit = false,
    this.onBackPress,
    this.onSearchPress,
    this.onNotificationPress,
    this.onCallPress,
    this.onEditPress,
  });

  @override
  Widget build(BuildContext context) {
    return GTRoundedContainer(
      radius: 0,
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.1),
          blurRadius: 5,
          offset: const Offset(1,1),
        ),
      ],
      child: AppBar(
        leading:
            showBackButton
                ? IconButton(
                  icon: Icon(Icons.arrow_back,color: GTColor.textColorMain,),
                  onPressed: onBackPress ?? () => Navigator.pop(context),
                )
                : null,
        title: GTText(
          text: title,
          fontSize: GTSize.fontSize20,
          fontWeight: FontWeight.w500,
          fontFamily: GTFont.fontMedium,
          textColor: GTColor.textColorMain,
        ),
      ),
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(kToolbarHeight);
}

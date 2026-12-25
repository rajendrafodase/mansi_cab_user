import 'package:flutter/material.dart';
import 'package:mansi_cab_user/gt_export.dart';

class GTPopupMenu extends StatelessWidget {
  final Widget child; // trigger (e.g., SvgPicture)
  final List<PopupMenuEntry<String>> items;
  final void Function(String)? onSelected;

  const GTPopupMenu({
    super.key,
    required this.child,
    required this.items,
    this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton<String>(
      color: GTColor.white,
      onSelected: onSelected,
      itemBuilder: (context) => items,
      child: child,
    );
  }
}

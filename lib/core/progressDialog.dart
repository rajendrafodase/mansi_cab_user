import 'package:flutter/material.dart';
import 'package:mansi_cab_user/gt_export.dart';

Widget ProgressDialog({
  required final Widget child,
  required final bool inAsyncCall,
  final double opacity = 0.5,
  final Color color = Colors.white,
  final Color? indicatorColor,
  final Animation<Color>? valueColor,
}) {
  final widgetList = <Widget>[child];
  if (inAsyncCall) {
    final modal = Stack(
      children: [
        Opacity(
          opacity: opacity,
          child: ModalBarrier(dismissible: false, color: color),
        ), // Opacity
        Center(
          child: Icon(Icons.circle),
          // child: SvgPicture.asset(
          //   IBImages.iMobile, width: IBSizes.size50,
          //   height: IBSizes.size50,
          // ), // SvgPicture.asset
        ), // Center
        Center(
          child: SizedBox(
            width: GTSize.size45,
            height: GTSize.size45,
            child: CircularProgressIndicator(
              color: indicatorColor ?? GTColor.primary,
              strokeWidth: GTSize.size5,
            ), // CircularProgressIndicator
          ),
        ),
      ],
    ); // Stack
    widgetList.add(modal);
  }
  return Stack(children: widgetList);
}

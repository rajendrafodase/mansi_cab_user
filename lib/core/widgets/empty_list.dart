import 'package:flutter/material.dart';
import 'package:mansi_cab_user/gt_export.dart';

class NoActiveData extends StatelessWidget {
  final double? height;
  final String image;
  final String? msg;

  const NoActiveData({
    super.key,
    this.height = 120,
    this.image = GTImage.noInternetConnection,
    this.msg = 'No Data Found',
  });

  @override
  Widget build(BuildContext context) {
    return GTRoundedContainer(
      radius: 0,
      height: height,
      backgroundColor: GTColor.transparent,
      width: MediaQuery.of(context).size.width,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Lottie.asset(
            image,
            width: MediaQuery.of(context).size.width,
            height: 100,
          ),

          SizedBox(height: GTSize.size20),
          GTText(
            text: msg,
            fontSize: GTSize.fontSize14,
            fontWeight: FontWeight.w600,
            fontFamily: GTFont.fontLight,
            textColor: GTColor.primary,
          ),
        ],
      ),
    );
  }
}

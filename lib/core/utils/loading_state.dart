import 'package:flutter/material.dart';
import 'package:mansi_cab_user/gt_export.dart';

class GTLoadingState extends StatelessWidget {
  final String imagePath;
  final String message;
  final String bodyMessage;
  final String buttonName;
  final bool viewButton;
  final double imageSize;
  final double topSpacing;
  final VoidCallback? onButtonClick;

  const GTLoadingState({
    super.key,
    this.imagePath = GTImage.jobPosition,
    this.message = "No Data Found",
    this.bodyMessage = "Try adjusting your filter or be the first to ask !",
    this.imageSize = GTSize.size80,
    this.buttonName = 'Add',
    this.viewButton = false,
    this.topSpacing = 100,
    this.onButtonClick
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(height: topSpacing),
            Image.asset(
              imagePath,
              height: imageSize,
              width: imageSize,
              color: GTColor.textColorMain,
            ),
            const SizedBox(height: GTSize.size16),
            GTText(
              text: message,
              fontSize: GTSize.fontSize18,
              fontWeight: FontWeight.w600,
              fontFamily: GTFont.fontMedium,
              textColor: GTColor.textColorMain,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: GTSize.size10),

            GTText(
              text: bodyMessage,
              fontSize: GTSize.fontSize12,
              fontWeight: FontWeight.w500,
              fontFamily: GTFont.fontLight,
              textColor: GTColor.textColorMain,
              textAlign: TextAlign.center,
            ),

            const SizedBox(height: GTSize.size10),
            viewButton?GestureDetector(
              onTap: onButtonClick,
              child: GTRoundedContainer(
                radius: GTSize.size10,
                backgroundColor: GTColor.primary,
                padding: EdgeInsets.symmetric(
                  horizontal: GTSize.padding8,
                  vertical: GTSize.padding5,
                ),
                child: GTText(
                  text: buttonName,
                  fontSize: GTSize.fontSize15,
                  fontWeight: FontWeight.w500,
                  fontFamily: GTFont.fontMedium,
                  textColor: GTColor.white,
                ),
              ),
            ):SizedBox(),
          ],
        ),
      ),
    );
  }
}
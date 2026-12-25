import 'package:flutter/material.dart';
import 'package:mansi_cab_user/gt_export.dart';

class DeleteAlert extends StatelessWidget {
  final VoidCallback? onDeleteTap;

  const DeleteAlert({super.key, this.onDeleteTap});

  dialogContent(BuildContext context) {
    return GTRoundedContainer(
      radius: GTSize.size10,
      child: Column(
        mainAxisSize: MainAxisSize.min, // makes dialog compact
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          // Title
          Padding(
            padding: const EdgeInsets.all(17.0),
            child: GTText(
              text: 'Delete',
              fontSize: GTSize.fontSize16,
              fontWeight: FontWeight.w500,
              fontFamily: GTFont.fontMedium,
              textColor: GTColor.black,
            ),
          ),

          Divider(
            height: 0.8,
            thickness: 0.9,
            indent: 1,
            color: GTColor.darkGrey,
          ),

          // Message
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: GTText(
              text: 'Are you sure you want to delete this document ?',
              fontSize: GTSize.fontSize14,
              fontWeight: FontWeight.w500,
              fontFamily: GTFont.fontMedium,
              textColor: GTColor.black,
            ),
          ),

          const SizedBox(height: 10),

          // Buttons row
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              TextButton(
                onPressed: () {
                  Navigator.of(context).pop(false); // cancel
                },
                child: GTText(
                  text: "Cancel",
                  fontSize: GTSize.fontSize14,
                  fontWeight: FontWeight.w500,
                  fontFamily: GTFont.fontMedium,
                  textColor: GTColor.primary,
                ),
              ),
              const SizedBox(width: 8),
              TextButton(
                onPressed: onDeleteTap,
                child: GTText(
                  text: "Delete",
                  fontSize: GTSize.fontSize14,
                  fontWeight: FontWeight.w600,
                  fontFamily: GTFont.fontMedium,
                  textColor: GTColor.error, // highlight logout
                ),
              ),
              const SizedBox(width: 8),
            ],
          ),
          const SizedBox(height: 8),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      elevation: 0.0,
      backgroundColor: Colors.transparent,
      child: dialogContent(context),
    );
  }
}

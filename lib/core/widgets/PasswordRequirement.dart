
import 'package:flutter/material.dart';

import '../../gt_export.dart';

class PasswordRequirement extends StatelessWidget {
  final String text;
  final bool isValid;

  const PasswordRequirement({
    super.key,
    required this.text,
    required this.isValid,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Row(
        children: [
          Icon(
            isValid ? Icons.check_circle : Icons.circle,
            size: 14,
            color: isValid ? Colors.green : GTColor.grey,
          ),
          const SizedBox(width: 6),
          GTText(
            text: text,
            fontSize: GTSize.fontSize12,
            fontWeight: FontWeight.w400,
            fontFamily: GTFont.fontLight,
            textColor: isValid ? Colors.green : GTColor.black,
          ),
        ],
      ),
    );
  }
}
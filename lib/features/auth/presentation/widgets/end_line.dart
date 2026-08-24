import 'package:bookia_app/core/constants/app_color.dart';

import 'package:flutter/material.dart';

class EndLine extends StatelessWidget {
  final String text;
  final String clickText;

  const EndLine({super.key, required this.text, required this.clickText});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          text,
          style: Theme.of(context).textTheme.bodySmall,
        ),
        GestureDetector(
          onTap: () {
            // إعادة إرسال الكود
          },
          child: Text(
            clickText,
            style: TextStyle(
              color: AppColors.primary,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ],
    );
  }
}

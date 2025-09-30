import 'package:flutter/material.dart';

import '../../../../../core/app_color.dart';

class CustomAuthButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;

  const CustomAuthButton({
    super.key,
    required this.text,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity, // بعرض الشاشة كله
      height: 46, // طول ثابت
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.white, // لون ثابت
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12), // دوران
          ),
          elevation: 2, // ظل خفيف
        ),
        onPressed: onPressed,
        child: Text(
          text,
          style: const TextStyle(
            color: AppColor.backgroundColor, // النص بالأسود عشان يبان
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}

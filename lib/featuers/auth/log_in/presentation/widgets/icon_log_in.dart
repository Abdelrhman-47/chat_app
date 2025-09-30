import 'package:flutter/material.dart';

class IconLogIn extends StatelessWidget {
  const IconLogIn({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 140),
      child: Transform.rotate(
        angle: 0.2,
        child: SizedBox(
          width: 150, // العرض
          height: 190, // الطول
          child: Image.asset(
            'assets/images/logo.png',
            fit: BoxFit.contain, // أو cover / fill
          ),
        ),
      ),
    );
  }
}

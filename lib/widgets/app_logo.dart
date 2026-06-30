import 'package:flutter/material.dart';

class AppLogo extends StatelessWidget {
  final double? height;
  final double? width;
  const AppLogo({super.key, this.height, this.width});

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      'assets/images/StoreAppLogo.png',
      width: width,
      height: height,
      fit: BoxFit.cover,
      alignment: Alignment(0.0, 0.0),
    );
  }
}

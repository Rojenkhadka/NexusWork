import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';

class AppLogo extends StatelessWidget {
  const AppLogo({super.key, this.size = 90});

  final double size;

  @override
  Widget build(BuildContext context) {
    return Image.asset('assets/images/logo.png', width: size, height: size);
  }
}

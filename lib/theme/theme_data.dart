import 'package:material_ui/material_ui.dart';
import 'package:nexuswork/constants/app_colors.dart';

ThemeData getApplicationTheme() {
  return ThemeData(
    useMaterial3: true,
    primarySwatch: Colors.blue,
    scaffoldBackgroundColor: AppColors.background,
    fontFamily: "OpenSans Regular",
  );
}

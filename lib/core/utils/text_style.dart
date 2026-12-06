import 'package:flutter/widgets.dart';
import 'package:smart_school/core/utils/app_font.dart';
import 'package:smart_school/core/utils/colors.dart';

class TextStyles {
  static TextStyle gittitlestyle({
    double fontSize = 18,
    FontWeight fontweight = FontWeight.bold,
    Color color = Appcolors.blak,
  }) {
    return TextStyle(
      fontFamily: AppFonts.poppins,
      fontSize: fontSize,
      fontWeight: fontweight,
      color: color,
    );
  }

  static TextStyle gitbodystyle({
    double fontSize = 16,
    FontWeight fontweight = FontWeight.normal,
    Color color = Appcolors.blak,
  }) {
    return TextStyle(
      fontFamily: AppFonts.poppins,
      fontSize: fontSize,
      fontWeight: fontweight,
      color: color,
    );
  }

}

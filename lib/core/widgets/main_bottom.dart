import 'package:flutter/material.dart';
import 'package:smart_school/core/utils/colors.dart';
import 'package:smart_school/core/utils/text_style.dart';

class mainbottom extends StatelessWidget {
  const mainbottom({
    super.key,
    required this.title,
    required this.onPresse,
    this.width,
    this.height,
  });
  final String title;
  final Function() onPresse;
  final double? width;
  final double? height;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width ?? double.infinity,
      height: height ?? 50,
      child: ElevatedButton(
        onPressed: onPresse,
        style: ElevatedButton.styleFrom(
          backgroundColor: Appcolors.primarycolor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        child: Text(
          title,
          style: TextStyles.gitbodystyle(color: Appcolors.white, fontSize: 25),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:smart_school/core/utils/colors.dart';

enum DialoqType { erroe, warning, success }

showeErrorDialoq(
  BuildContext context,
  String message, [
  DialoqType type = DialoqType.erroe,
]) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      backgroundColor: type == DialoqType.erroe
          ? Appcolors.red
          : type == DialoqType.warning
          ? Appcolors.orange
          : Appcolors.primarycolor,
      content: Text(message),
    ),
  );
}

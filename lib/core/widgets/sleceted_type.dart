import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:smart_school/core/utils/colors.dart';
import 'package:smart_school/core/utils/text_style.dart';

class sleceted_type extends StatelessWidget {
  const sleceted_type({
    super.key,
    required this.name,
    required this.icon,
    required this.descrption, required this.onpress,
  });
  final String name;
  final String descrption;
  final IconData icon;
  final VoidCallback onpress;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onpress,
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Container(
          width: double.infinity,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: Appcolors.primarycolor, width: 2),
          ),
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                Icon(icon, color: Appcolors.primarycolor, size: 35),
                Gap(10),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(name, style: TextStyles.gittitlestyle()),
                    Gap(2),
                    Text(descrption, style: TextStyles.gitbodystyle()),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

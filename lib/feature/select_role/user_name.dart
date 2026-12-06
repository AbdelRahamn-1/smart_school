import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:smart_school/core/functions/navgetion.dart';
import 'package:smart_school/core/utils/colors.dart';
import 'package:smart_school/core/utils/text_style.dart';
import 'package:smart_school/core/widgets/sleceted_type.dart';
import 'package:smart_school/feature/main/parent_login.dart';
import 'package:smart_school/feature/main/student_login.dart';

class UserName extends StatelessWidget {
  const UserName({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Container(
              decoration: BoxDecoration(
                color: Appcolors.primarycolor,
                borderRadius: BorderRadius.circular(15),
              ),
              child: Padding(
                padding: const EdgeInsets.all(3.0),
                child: Icon(
                  Icons.school_outlined,
                  color: Appcolors.white,
                  size: 40,
                ),
              ),
            ),
            Gap(5),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(text: "Edu", style: TextStyles.gittitlestyle()),
                      TextSpan(
                        text: "Smart.",
                        style: TextStyles.gittitlestyle(
                          color: Appcolors.primarycolor,
                        ),
                      ),
                    ],
                  ),
                ),

                Text('Academy', style: TextStyles.gitbodystyle()),
              ],
            ),
          ],
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                height: 450,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  color: Appcolors.white,
                  border: Border.all(color: Appcolors.primarycolor, width: 2),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Welcom Back',
                      style: TextStyles.gittitlestyle(fontSize: 50),
                    ),
                    Gap(5),
                    Text(
                      'Select your role to continue',
                      style: TextStyles.gitbodystyle(fontSize: 20),
                    ),
                    Gap(25),
                    sleceted_type(
                      name: 'Student',
                      icon: Icons.menu_book_outlined,
                      descrption: 'Your learning journy,all in one place',
                      onpress: () {
                        context.PushTo(StudentLogin());
                      },
                    ),
                    Gap(15),
                    sleceted_type(
                      name: 'parent',
                      icon: Icons.people_outline,
                      descrption: 'Stay connected to your child\'s progress',
                      onpress: () {
                        context.PushTo(ParentLogin());
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

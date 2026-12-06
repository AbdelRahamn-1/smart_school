import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:smart_school/core/functions/dialoqs.dart';
import 'package:smart_school/core/functions/navgetion.dart';
import 'package:smart_school/core/servieses/local_storage_wiht_hive.dart';
import 'package:smart_school/core/utils/colors.dart';
import 'package:smart_school/core/utils/text_style.dart';
import 'package:smart_school/core/widgets/main_bottom.dart';
import 'package:smart_school/feature/home/student_dashboard.dart';

class ParentLogin extends StatefulWidget {
  const ParentLogin({super.key});

  @override
  State<ParentLogin> createState() => _ParentLoginState();
}

class _ParentLoginState extends State<ParentLogin> {
  bool isPasswordVisible = false;
  final TextEditingController parentusername = TextEditingController();
  final TextEditingController parentpassword = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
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
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text('Welcom', style: TextStyles.gittitlestyle(fontSize: 30)),
              Gap(5),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Email / Username*', style: TextStyles.gitbodystyle()),
                  TextFormField(
                    controller: parentusername,
                    decoration: InputDecoration(
                      hintText: 'Enter your Name',
                      prefixIcon: Icon(Icons.person),
                    ),
                  ),
                  Gap(10),
                  Text('Password*', style: TextStyles.gitbodystyle()),
                  TextFormField(
                    controller: parentpassword,
                    obscureText: !isPasswordVisible,
                    decoration: InputDecoration(
                      hintText: 'Enter your PassWord',
                      suffixIcon: IconButton(
                        onPressed: () {
                          setState(() {
                            isPasswordVisible = !isPasswordVisible;
                          });
                        },
                        icon: Icon(
                          isPasswordVisible
                              ? Icons.visibility_outlined
                              : Icons.visibility_off_outlined,
                        ),
                      ),
                    ),
                  ),
                  Gap(30),
                  mainbottom(
                    title: 'Login',
                    onPresse: () {
                      if (parentpassword.text.isNotEmpty &&
                          parentusername.text.isNotEmpty) {
                        LocalStorage.cachData(
                          LocalStorage.email,
                          parentusername.text,
                        );
                        LocalStorage.cachData(
                          LocalStorage.password,
                          parentpassword.text,
                        );

                        context.PushReblacementTo(StudentDashboard());
                      } else if (parentpassword.text.isEmpty &&
                          parentusername.text.isNotEmpty) {
                        showeErrorDialoq(context, 'please enter password');
                      } else if (parentpassword.text.isNotEmpty &&
                          parentusername.text.isEmpty) {
                        showeErrorDialoq(
                          context,
                          'please enter yuor Email/username',
                        );
                      } else if (parentpassword.text.isEmpty &&
                          parentusername.text.isEmpty) {
                        showeErrorDialoq(
                          context,
                          'please enter yuor Email/username and password',
                        );
                      }
                    },
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

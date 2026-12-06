import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:smart_school/core/costants/appamges.dart';
import 'package:smart_school/core/functions/navgetion.dart';
import 'package:smart_school/core/utils/colors.dart';
import 'package:smart_school/feature/select_role/user_name.dart';

class Splashsscreen extends StatefulWidget {
  const Splashsscreen({super.key});

  @override
  State<Splashsscreen> createState() => _SplashsscreenState();
}

class _SplashsscreenState extends State<Splashsscreen> {
  @override
   void initState() {
    super.initState();
    
    Future.delayed(Duration(seconds: 2), () {
    context.PushReblacementTo(UserName()) ;
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Appcolors.white,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Lottie.asset(
                Appamges.logo,
                width: 300,
                height: 300,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

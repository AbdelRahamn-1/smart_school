import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:smart_school/core/servieses/local_storage_wiht_hive.dart';
import 'package:smart_school/core/utils/app_font.dart';
import 'package:smart_school/core/utils/colors.dart';
import 'package:smart_school/core/utils/text_style.dart';
import 'package:smart_school/feature/select_role/splashsscreen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  await Hive.openBox('user');
  LocalStorage.init();
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: AppFonts.poppins,
        appBarTheme: const AppBarTheme(
          centerTitle: true,
          foregroundColor: Appcolors.primarycolor,
          titleTextStyle: TextStyle(
            color: Appcolors.primarycolor,
            fontSize: 16,
            fontWeight: FontWeight.normal,
            fontFamily: AppFonts.poppins,
          ),
        ),
        inputDecorationTheme: InputDecorationTheme(
          hintStyle: TextStyles.gitbodystyle(),
          enabledBorder: OutlineInputBorder(
            borderSide: const BorderSide(color: Appcolors.primarycolor),
            borderRadius: BorderRadius.circular(10),
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: const BorderSide(color: Appcolors.primarycolor),
            borderRadius: BorderRadius.circular(10),
          ),
          errorBorder: OutlineInputBorder(
            borderSide: const BorderSide(color: Appcolors.red),
            borderRadius: BorderRadius.circular(10),
          ),
          focusedErrorBorder: OutlineInputBorder(
            borderSide: const BorderSide(color: Appcolors.primarycolor),
            borderRadius: BorderRadius.circular(10),
          ),
        ),
      ),
      home: const Splashsscreen(),
    );
  }
}

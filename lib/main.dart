import 'package:flutter/material.dart';
import 'package:global_app/screen/auth/login_screen.dart';
import 'package:global_app/screen/auth/splash_screen.dart';
import 'package:global_app/screen/home/home_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'controllers/language_controller.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'core/theme/app_theme.dart';

final LanguageController languageController = LanguageController();


void main()  {


  runApp( MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key,});

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: languageController,
      builder: (context, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          theme: AppTheme.darkTheme,
          locale: languageController.locale,

          supportedLocales: const [
            Locale('en'),
            Locale('gu'),
            Locale('hi'),
          ],

          localizationsDelegates: const [
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],

          home: SplashScreen(),        );
      },
    );
  }
}






// import 'package:flutter/material.dart';
// import 'package:global_app/screen/auth/login_screen.dart';
// import 'package:global_app/screen/home/home_screen.dart';
// import 'controllers/language_controller.dart';
// import 'core/theme/app_theme.dart';
//
// final LanguageController languageController = LanguageController();
//
// void main() {
//   runApp(const MyApp());
// }
//
// class MyApp extends StatelessWidget {
//   const MyApp({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return AnimatedBuilder(
//       animation: languageController,
//       builder: (context, child) {
//         return MaterialApp(
//           debugShowCheckedModeBanner: false,
//           locale: languageController.locale,
//           home: const LoginScreen(),
//         );
//       },
//     );
//
//     // return MaterialApp(
//     //   debugShowCheckedModeBanner: false,
//     //   theme: AppTheme.darkTheme,
//     //   home: LoginScreen(),
//     // );
//   }
// }
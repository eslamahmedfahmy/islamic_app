// ignore_for_file: depend_on_referenced_packages
import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:islam_app/constant/color.dart';
import 'package:islam_app/controller/bottom_navigation_bar_controller.dart';
import 'package:islam_app/navigator/routes.dart';
import 'package:islam_app/pages/onboarding/on_boarding_screen/onboarding.dart';
import 'package:islam_app/pages/splash_screen/splach_screen.dart';
import 'package:islam_app/shared/dark_provider.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sizer/sizer.dart';

import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);

  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  //  onboarding ده الجزاء الخاص ان التطبيق يعرض شاشه البدايه مره واحده
  final prefs = await SharedPreferences.getInstance();
  final showHome = prefs.getBool('showHome') ?? false;
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
        ChangeNotifierProvider(create: (_) => HomeController()),
      ],
      child: MyApp(showHome: showHome),
    ),
  );
  // .............................
}

class MyApp extends StatelessWidget {
  const MyApp({super.key, this.showHome});
  final bool? showHome;
  final bool isDarkMode = false;
  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);

    return Sizer(
      builder: (context, orientation, deviceType) {
        return MaterialApp(
          theme: ThemeData(
            //  الوضع النهار
            textTheme: TextTheme(
              bodyLarge: TextStyle(
                fontSize: 22, // الحجم الافتراضي للخط في الوضع النهاري
              ),
            ),
            iconTheme: IconThemeData(color: Colors.black),
            primarySwatch: Colors.blue,
            brightness: Brightness.light,
            appBarTheme: AppBarTheme(
              backgroundColor: Colors.white,
              iconTheme: IconThemeData(color: Colors.black),
            ),
          ),
          darkTheme: ThemeData.dark().copyWith(
            iconTheme: IconThemeData(
              color: Colors.white,
            ), // لون الأيقونات في الوضع الليلي

            appBarTheme: AppBarTheme(
              backgroundColor: kColorDarkApp, // لون الخلفية في الوضع الليلي
              iconTheme: IconThemeData(color: Colors.white),
            ),

            cardColor: kColorDarkApp, // تغيير لون الـ Card في الوضع الليلي
            // تغيير لون ال BottomNavigationBarItem في الوضع الليلي
            bottomNavigationBarTheme: BottomNavigationBarThemeData(
              backgroundColor: Color(
                0xff102667,
              ), // تغيير لون Background في الوضع الليلي

              selectedItemColor: kColorDarkApp, // اللون الجديد
              unselectedItemColor:
                  Colors.white, // لون BottomNavigationBarItem في الوضع الليلي
            ),
            //  الوضع الليلي
            colorScheme: ColorScheme.dark(
              primary: Colors.yellow, // لون ال Primary color في الوضع الليلي
              onPrimary: kColorDarkApp, // لون النص في الوضع الليلي
              surface: Colors.grey, // لون ال Surface في الوضع الليلي
              onSurface: Colors.white, // لون النص في الوضع الليلي
              secondary:
                  Colors.orange, // لون ال Secondary color في الوضع الليلي
              onSecondary: kColorDarkApp, // لون النص في الوضع الليلي
            ),
            // تغيير لون الخلفية الافتراضي للتطبيق في الوضع الليلي
            scaffoldBackgroundColor: kColorDarkApp,
            // تغيير لون الحدود لكل عناصر التطبيق في الوضع الليلي
            dividerColor: Colors.white,
            // تغيير لون الخط في جميع أنحاء التطبيق في الوضع الليلي
            textTheme: TextTheme(
              bodyLarge: TextStyle(
                fontSize: 22,
                color: Colors.white, // تغيير لون الـ text في الوضع الليلي
              ),
              bodyMedium: TextStyle(
                color: Colors.white, // تغيير لون الـ text في الوضع الليلي
              ),
              titleLarge: TextStyle(
                color: Colors.white, // تغيير لون الـ text في الوضع الليلي
              ),
            ),
          ),
          //  دي بتتاكد ان الوضع الحالي ليلي ولا نهار وتعرضه
          themeMode: themeProvider.isDarkModeEnabled
              ? ThemeMode.dark
              : ThemeMode.light,

          locale: Locale('ar', 'EG'),

          localizationsDelegates: const [
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          supportedLocales: const [
            // Must match the locale above, or Flutter asserts in debug and
            // falls back to English number and date formatting.
            Locale('ar', 'EG'),
          ],
          debugShowCheckedModeBanner: false,
          // initialRoute: AppRoute.onBoarding,
          // اول ما التطبيق يفتح لي اول مره فقط onboarding ده الجزاء الخاص ان التطبيق يعرض شاشه البدايه مره واحده
          routes: routes,
          home: Directionality(
            textDirection: TextDirection.ltr,
            child: showHome! ? SplachScreen() : OnBoarding(),
          ),
        );
      },
    );
  }
}

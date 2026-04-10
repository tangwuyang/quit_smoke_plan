import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:quit_smoke_plan/l10n/app_localizations.dart';
import 'package:quit_smoke_plan/page/SplashPage.dart';
import 'package:quit_smoke_plan/page/animation_page.dart';
import 'package:quit_smoke_plan/page/onboarding_page.dart';
import 'package:quit_smoke_plan/page/smoking_harm_page.dart';
import 'package:quit_smoke_plan/page/test/es_local.dart';
import 'package:quit_smoke_plan/page/welcome_page.dart';
import 'package:quit_smoke_plan/theme/theme.dart';
import 'package:quit_smoke_plan/widget/animation_page1.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> with SingleTickerProviderStateMixin{

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
  }
  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return
      ScreenUtilInit(
        designSize: Size(430, 932), // 设计稿尺寸（如 iPhone X）
        minTextAdapt: true,
        splitScreenMode: true,
        builder: (context, child) => MaterialApp(
          title: '戒烟吧',
          theme: themeData(context),
          home:
          MaterialApp(
            // localizationsDelegates: [
            //   GlobalMaterialLocalizations.delegate,
            //   GlobalWidgetsLocalizations.delegate,
            //   GlobalCupertinoLocalizations.delegate,
            // ],  //配置方式1
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            // supportedLocales: <Locale>[
            //   const Locale('en'), // 英语
            //   const Locale('zh'), // 中文
            //   Locale('es'),     //西班牙语
            //   Locale('ja'),     //西班牙语
            //   // 可以添加更多语言支持
            // ], //配置方式2
            supportedLocales: AppLocalizations.supportedLocales,
            home: const OnboardingPage(),
        ),
      ),

    );
  }
}

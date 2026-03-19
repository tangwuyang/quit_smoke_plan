import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:quit_smoke_plan/page/SplashPage.dart';
import 'package:quit_smoke_plan/page/animation_page.dart';
import 'package:quit_smoke_plan/page/smoking_harm_page.dart';
import 'package:quit_smoke_plan/page/welcome_page.dart';
import 'package:quit_smoke_plan/theme/theme.dart';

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
    return LayoutBuilder(
      builder: (context, constraints) {
        return ScreenUtilInit(
          designSize: Size(430, 932), // 设计稿尺寸（如 iPhone X）
          minTextAdapt: true,
          splitScreenMode: true,
          builder: (context, child) => MaterialApp(
            title: '戒烟吧',
            theme: themeData(context),
            home: const AnimationPage(),
          ),
        );
      }
    );
  }
}

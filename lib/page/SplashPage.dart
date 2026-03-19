import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:quit_smoke_plan/common/config/config.dart';
import 'package:quit_smoke_plan/common/local/local_storage.dart';
import 'package:quit_smoke_plan/page/HomePage.dart';
import 'package:quit_smoke_plan/page/onboarding_page.dart';
import 'package:quit_smoke_plan/page/welcome_page.dart';

import '../shared/presentation/utils/sizing.dart';

class Splashpage extends StatefulWidget {
  const Splashpage({super.key});

  @override
  State<Splashpage> createState() => _SplashpageState();
}

class _SplashpageState extends State<Splashpage>
    with SingleTickerProviderStateMixin {
  bool animated = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((d) {
      setState(() => animated = true);
    });
    _checkFirstLaunch();
  }

  Future<void> _checkFirstLaunch() async {
    // 延迟3秒后检查是否是首次启动
    await Future.delayed(const Duration(milliseconds: 3000));
    
    if (!mounted) return;
    
    // 检查是否已经完成初始设置（有开始时间）
    final String? startTime = await LocalStorage.get(Config.START_TIME);
    
    if (startTime != null && startTime.isNotEmpty) {
      // 已经设置过，直接进入首页
      if (mounted) {
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(builder: (context) => const Homepage()),
        );
      }
      return;
    }
    
    // 检查是否已看过引导页
    final bool hasSeenOnboarding = await LocalStorage.get('has_seen_onboarding') ?? false;
    
    if (!mounted) return;
    
    if (hasSeenOnboarding) {
      // 已看过引导页，直接进入设置页
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (context) => const WelcomePage()),
      );
    } else {
      // 首次使用，进入引导页
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (context) => const OnboardingPage()),
      );
    }
  }

  Widget _buildFadeInItem({required int delay, required Widget child}) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0.0, end: animated ? 1.0 : 0.0),
      duration: const Duration(milliseconds: 800),
      curve: Curves.easeInOut,
      builder: (context, value, _) {
        // 根据延迟调整透明度
        final double adjustedValue = animated
            ? (value > delay / 1000 ? (value - delay / 1000) / (1 - delay / 1000) : 0.0)
            : value;
        return Opacity(
          opacity: adjustedValue.clamp(0.0, 1.0),
          child: child,
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: TweenAnimationBuilder(
        tween: animated
            ? Tween<double>(begin: 1, end: 0)
            : Tween<double>(begin: 0, end: 1),
        key: ValueKey(animated),
        curve: Curves.fastOutSlowIn,
        duration: const Duration(milliseconds: 3000),
        builder: (context, animation, _) {
          return SafeArea(
            child: Padding(
              padding: AppSizing.kMainPadding(context),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Logo 动画
                  _buildFadeInItem(
                    delay: 0,
                    child: Container(
                      width: 150.w,
                      height: 150.w,
                      decoration: BoxDecoration(
                        color: const Color(0xFF00AA58).withAlpha(25),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        Icons.smoke_free,
                        size: 80.w,
                        color: const Color(0xFF00AA58),
                      ),
                    ),
                  ),
                  SizedBox(height: 40.h),
                  
                  // 应用名称
                  _buildFadeInItem(
                    delay: 300,
                    child: Text(
                      '戒烟吧',
                      style: TextStyle(
                        fontSize: 36.sp,
                        fontWeight: FontWeight.bold,
                        color: const Color(0xFF101112),
                      ),
                    ),
                  ),
                  SizedBox(height: 16.h),
                  
                  // 副标题
                  _buildFadeInItem(
                    delay: 500,
                    child: Text(
                      '开启健康生活新旅程',
                      style: TextStyle(
                        fontSize: 18.sp,
                        color: const Color(0xFFA1B0CA),
                      ),
                    ),
                  ),
                  
                  const Spacer(),
                  
                  // 加载指示器
                  _buildFadeInItem(
                    delay: 700,
                    child: SizedBox(
                      width: 24.w,
                      height: 24.w,
                      child: const CircularProgressIndicator(
                        strokeWidth: 2,
                        valueColor: AlwaysStoppedAnimation<Color>(
                          Color(0xFF00AA58),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 40.h),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

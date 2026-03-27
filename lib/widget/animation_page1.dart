import 'package:flutter/material.dart';

import 'animation_page2.dart';

class AnimationPage1 extends StatelessWidget {
  const AnimationPage1({super.key});

  //自定义路由动画
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('路由动画演示')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _buildButton(context, '淡入淡出', TransitionType.fade),
            _buildButton(context, '缩放', TransitionType.scale),
            _buildButton(context, '滑动(右)', TransitionType.slideRight),
            _buildButton(context, '旋转', TransitionType.rotation),
            _buildButton(context, '组合动画', TransitionType.combo),
          ],
        ),
      ),
    );
  }

  Widget _buildButton(BuildContext context, String text, TransitionType type) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8),
      child: ElevatedButton(
        child: Text(text),
        onPressed: () => _navigateToDetail(context, type),
      ),
    );
  }

  void _navigateToDetail(BuildContext context, TransitionType type) {
    Navigator.push(
      context,
      CustomPageRoute(
        DetailPage(),
        type: type,
        duration: Duration(milliseconds: 1800),
      ),
    );
  }

}


enum TransitionType { fade, scale, slideRight, rotation, combo }

class CustomPageRoute extends PageRouteBuilder {
  final Widget widget;
  final TransitionType type;
  final Duration duration;

  CustomPageRoute(this.widget, {required this.type, required this.duration})
      : super(
    transitionDuration: duration,
    pageBuilder: (context, animation, secondaryAnimation) => widget,
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      switch (type) {
        case TransitionType.fade:
          return FadeTransition(opacity: animation, child: child);
        case TransitionType.scale:
          return ScaleTransition(scale: animation, child: child);
        case TransitionType.slideRight:
          return SlideTransition(
            position: Tween<Offset>(
              begin: Offset(1.0, 0.0),
              end: Offset.zero,
            ).animate(animation),
            child: child,
          );
        case TransitionType.rotation:
          return RotationTransition(
            turns: Tween(begin: 0.0, end: 1.0).animate(animation),
            child: child,
          );
        case TransitionType.combo:
          return ScaleTransition(
            scale: animation,
            child: FadeTransition(
              opacity: animation,
              child: SlideTransition(
                position: Tween<Offset>(
                  begin: Offset(0.0, 0.5),
                  end: Offset.zero,
                ).animate(animation),
                child: child,
              ),
            ),
          );
      }
    },
  );
}
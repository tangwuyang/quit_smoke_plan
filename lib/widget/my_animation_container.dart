import 'package:flutter/material.dart';

class MyAnimationContainer extends StatefulWidget {
  const MyAnimationContainer({super.key});

  @override
  State<MyAnimationContainer> createState() => _MyAnimationContainerState();
}

class _MyAnimationContainerState extends State<MyAnimationContainer> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;
  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this,duration: Duration(seconds: 1))
    ..addListener((){
      setState(() {
      });
    });
    _animation = CurvedAnimation(parent: _controller, curve: Curves.elasticInOut);
    _animation = Tween<double>(begin: 100,end: 300).animate(_controller);
    // _controller.reverse(from: 1);
    _controller.forward();

  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: _animation.value,
        height: _animation.value,
        color: Colors.red,
      ),
    );
  }
}

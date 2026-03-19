import 'package:flutter/material.dart';

class MyAnimationContainer2 extends AnimatedWidget{
  Animation<double> animation;
  MyAnimationContainer2({required this.animation}):super(listenable:animation);

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
   return Scaffold(
     body: Container(
       width: animation.value,
       height: animation.value,
       color: Colors.blue,
     ),
   );
  }
}
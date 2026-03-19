import 'package:flutter/material.dart';
import 'package:quit_smoke_plan/widget/my_animation_container.dart';

import '../widget/my_animation_container2.dart';

class AnimationPage extends StatefulWidget {
  const AnimationPage({super.key});

  @override
  State<AnimationPage> createState() => _AnimationPageState();
}

class _AnimationPageState extends State<AnimationPage>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller =
        AnimationController(vsync: this, duration: Duration(seconds: 2));
          // ..addListener(() {
          //   setState(() {});
          // });
    _animation = Tween<double>(begin: 100, end: 400).animate(_controller);
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  //方式1直接使用AnimationController+animation  必须要添加addListener 并且在内部setSate否则动画不更新
  //方式2 继承AnimationWidget 传入animation。 不需要调用addListener,自动管理
  //方式2 AnimatedBuilder 也不需要调用addListener,自动管理
  @override
  Widget build(BuildContext context) {
    // return Scaffold(body: AnimatedContainer(duration: Duration(seconds: 1),width: 200,height: 200,color: Colors.blue,));
    return Scaffold(
      body: AnimatedBuilder(
        animation: _animation,
        child: Image.network(
          'https://image.baidu.com/search/detail?adpicid=0&b_applid=9218476161116966507&bdtype=0&commodity=&copyright=&cs=253895180%2C1974096347&di=7609719975837696001&fr=click-pic&fromurl=http%253A%252F%252Fweibo.com%252F7546077839%252FQ2Z3Hn4vG&gsm=1e&hd=&height=0&hot=&ic=&ie=utf-8&imgformat=&imgratio=&imgspn=0&is=0%2C0&isImgSet=&latest=&lid=c45360570014766f&lm=&objurl=https%253A%252F%252Fww2.sinaimg.cn%252Fmw690%252F008eGzyTly1i51htatwynj30ai073dh1.jpg&os=4055714157%2C1386240978&pd=image_content&pi=0&pn=2&rn=1&simid=3433496934%2C373337400&tn=baiduimagedetail&width=0&word=flutter%E5%8A%A8%E7%94%BB&z=',
        ),
        // child: Container(width: 100,height: 100,color: Colors.yellow,),
        builder: (context, child) {
          return SizedBox(width: _animation.value, height: _animation.value,child: child,);
        },
      ),
    );
  }
}

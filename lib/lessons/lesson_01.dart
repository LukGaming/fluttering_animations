import 'package:flutter/material.dart';

class Lesson01 extends StatefulWidget {
  const Lesson01({super.key});

  @override
  State<Lesson01> createState() => _Lesson01State();
}

class _Lesson01State extends State<Lesson01>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  //0.0 -> start of animation -> opacity -> 0
  //0.5 -> middle of animation -> opacity -> 50
  //1 -> end of animation -> opacity 1

  @override
  void initState() {
    super.initState();
    _controller =
        AnimationController(vsync: this, duration: Duration(seconds: 2));
    _animation = Tween<double>(begin: 0, end: 1).animate(_controller);

    _controller.repeat(reverse: true);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Lesson 01"),
      ),
      body: Center(
        child: FadeTransition(
          opacity: _animation,
          child: Container(
            width: 200,
            height: 200,
            decoration: BoxDecoration(
              color: Colors.lightBlue,
              borderRadius: BorderRadius.circular(
                16,
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}

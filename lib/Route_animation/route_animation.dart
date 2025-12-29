
import 'dart:async';

import 'package:flutter/material.dart';

class RouteAnimation extends StatefulWidget {
  const RouteAnimation({super.key});

  @override
  State<RouteAnimation> createState() => _RouteAnimationState();
}

class _RouteAnimationState extends State<RouteAnimation> with SingleTickerProviderStateMixin{
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {

    super.initState();
    _controller = AnimationController(vsync: this, duration: Duration(milliseconds: 500));
    _scaleAnimation = Tween<double>(begin: 1, end: 10).animate(_controller);

    _controller.addListener(() {
      if(_controller.isCompleted){
        Navigator.of(context).push(PageRouteBuilder(pageBuilder: (context, animation, secondaryAnimation) {
          return Destination();
        },
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          //final _slide = Tween<Offset>(begin: Offset(0, -1), end: Offset.zero).animate(CurvedAnimation(parent: animation, curve: Curves.easeInOut));
          final opacity = Tween<double>(begin: 0, end: 1).animate(CurvedAnimation(parent: animation, curve: Curves.easeInOut));
          
          return AnimatedOpacity(opacity: opacity.value,duration: Duration(milliseconds: 3000), curve: Curves.easeInOut, child: child,);

        },
        ));


        Timer(Duration(milliseconds: 500), (){
        _controller.reset();
      });
      }

      
    });

  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('animate page route'),),
      body: GestureDetector(
        onTap: (){
          _controller.forward();
          
        },
        child: ScaleTransition(
          scale: _scaleAnimation,
          child: Center(
            child: Container(
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.blue,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class Destination extends StatelessWidget {
  const Destination({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Go back'),),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          color: Colors.blue
        ),
      ),
    );
  }
}
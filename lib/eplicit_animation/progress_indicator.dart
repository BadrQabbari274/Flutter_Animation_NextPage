import 'package:flutter/material.dart';



class ProgressIndicator1 extends StatefulWidget {
  const ProgressIndicator1({super.key, required this.iProgress, required this.iColor});

  final double iProgress;
  final Color iColor;

  @override
  State<ProgressIndicator1> createState() => _ProgressIndicator1State();
}

class _ProgressIndicator1State extends State<ProgressIndicator1> with SingleTickerProviderStateMixin{
  
  late AnimationController _controller;
  late Animation<double>   _animation;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _controller = AnimationController(vsync: this, duration: Duration(milliseconds: 1000));
    _animation = Tween(begin: 0.0, end: widget.iProgress).animate(_controller);
  }
 
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
    appBar:  AppBar(title: Text('Animate Indicator')),
    body: Center(
      child: AnimatedBuilder(
        animation: _animation,
        builder: (context, child) => Stack(
          alignment: AlignmentGeometry.center,
          children: [
            SizedBox(
              width: 150,
              height: 150,
              child: CircularProgressIndicator(
                strokeWidth: 10,
                backgroundColor: Colors.grey.shade100,
                color: widget.iColor,
                value: _animation.value,
              ),
            ),
            
              Text('${(_animation.value * 100).toStringAsFixed(0)} %', style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold
              ),),
          ],
        ),
      ),
    ),
    floatingActionButton: FloatingActionButton(onPressed: (){
      _controller.forward();
      if(_controller.isCompleted){
        _controller.reset();
        _controller.forward();
      }
    }, child: Icon(Icons.play_arrow),),
    );
  }
}
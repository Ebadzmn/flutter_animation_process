import 'package:flutter/material.dart';

class Level1 extends StatefulWidget {
  const Level1({super.key});

  @override
  State<Level1> createState() => _Level1State();
}

class _Level1State extends State<Level1> {
  double boxSize = 100;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          SizedBox(height: 100),
          Center(
            child: AnimatedContainer(
              width: boxSize,
              height: boxSize,
              color: Colors.blue,
              duration: Duration(seconds: 1),
              curve: Curves.easeInOut,
            ),
          ),
          SizedBox(height: 100),
          ElevatedButton(
            onPressed: () {
              setState(() {
                boxSize = boxSize == 100 ? 200 : 100;
              });
            },
            child: Text('Click Here'),
          ),
        ],
      ),
    );
  }
}

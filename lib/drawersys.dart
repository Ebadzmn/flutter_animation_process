import 'package:flutter/material.dart';

class Drawersys extends StatelessWidget {
  const Drawersys({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topRight: Radius.circular(30),
          bottomRight: Radius.circular(30),
        ),
      ),
      child: Column(children: [Text('Account Name : Ebaduzzaman')]),
    );
  }
}

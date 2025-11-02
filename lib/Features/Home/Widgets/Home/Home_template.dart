import 'package:flutter/material.dart';

class HomeTemplate extends StatelessWidget {
  final Widget? bodyContent;
  final PreferredSizeWidget? appBar;

  const HomeTemplate({super.key, this.bodyContent, this.appBar});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF161022),
      appBar: appBar,
      body: bodyContent ?? Container(),
    );
  }
}

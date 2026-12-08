import 'dart:async';

import 'package:flutter/material.dart';

import 'package:insta_clone/Screens/login/loginscreen.dart';
import 'package:insta_clone/Widgets/uihelper.dart';

class Splashscreen extends StatefulWidget {
  const Splashscreen({super.key});
  @override
  State<Splashscreen> createState() => _SplashscreenState();
}

class _SplashscreenState extends State<Splashscreen> {
  @override
  void initState() {
    super.initState();
    Timer(Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => LoginScreen()),
      ); // push replacememt is used when user click back button to wo app sy bahir a jay.
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            UiHelper.customImage(
              imgurl: "logo.png",
              height: 90,
              width: 90,
              cacheWidth: 270,
              cacheHeight: 270,
            ),
            SizedBox(height: 16),
            UiHelper.customImage(
              imgurl: "instagram.png",
              height: 48,
              width: 140,
            ),
          ],
        ),
      ),
    );
  }
}

import 'dart:async';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:tech_glorious/home_page.dart';

class SplashScreen extends StatefulWidget {
  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Timer(
        Duration(seconds: 4),
        () => Navigator.of(context).pushReplacement(MaterialPageRoute(
            builder: (BuildContext context) => HomePage())));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Image.asset('assets/tech logo.png', height: 250, width: 250,),
            SizedBox(height: 20,),
            // Text(
            //                 'TECH GLORIOUS',
            //                 style: GoogleFonts.quicksand(
            //                   textStyle: Theme.of(context)
            //                       .textTheme
            //                       .headlineLarge!
            //                       .copyWith(
            //                         fontWeight: FontWeight.bold,
            //                         fontSize: 24.0,
            //                       ),
            //                 ),
            //               ),
          ],
        ),
      ),
    );
  }
}
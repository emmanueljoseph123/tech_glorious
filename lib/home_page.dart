

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:tech_glorious/first_screen.dart';
import 'package:video_player/video_player.dart';

class HomePage extends StatefulWidget {
  @override
  HomePageState createState() => HomePageState();
}

class HomePageState extends State<HomePage> {
  bool loading = false;
  late VideoPlayerController _controller;

  @override
  void initState() {
    super.initState();
    _controller = VideoPlayerController.asset('assets/video.mp4')
      ..initialize().then((_) {
        // Ensure the first frame is shown after the video is initialized, even before the play button has been pressed.
        setState(() {
          print('video');
        });
      });
    _controller.play();
    _controller.setLooping(true);
  }

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      body: SingleChildScrollView(
            child: SizedBox(
              child: Column(
                children: [
                  SizedBox(
                    height: MediaQuery.of(context).size.height / 3,
                    child: Image.asset(
                      'assets/tech glorious.png',
                      height: MediaQuery.of(context).size.height / 3,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                  ),
                  Container(
                    height: 4,
                    width: double.infinity,
                    color: Colors.blue,
                  ),
                  SizedBox(
                    height: MediaQuery.of(context).size.height / 3,
                    width: double.infinity,
                    child: _controller.value.isInitialized
                        ?
                    AspectRatio(
                      aspectRatio: MediaQuery.of(context).size.height/MediaQuery.of(context).size.width,
                          child: Stack(
                              alignment: Alignment.topCenter,
                              children: [
                                VideoPlayer(_controller),
                                Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text(
                                      'Transforming Ideas Into Beautiful Experiences',
                                      style: GoogleFonts.openSans(
                                          fontSize: 20,
                                          fontWeight: FontWeight.bold,
                                          color: Colors.white),
                                      textAlign: TextAlign.center,
                                    ),
                                    SizedBox(height: 10,),
                                    ElevatedButton(
                                      onPressed: () {
                                        Navigator.push(
                                          context,
                                          MaterialPageRoute(builder: (context) => HomeView()),
                                        );
                                      },
                                      child: Text('Discover More'),
                                      style: ElevatedButton.styleFrom(shape: StadiumBorder()),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                        )
                        : Container(),
                  ),
                  Container(
                    height: 4,
                    width: double.infinity,
                    color: Colors.blue,
                  ),
                  SizedBox(
                    height: MediaQuery.of(context).size.height / 3,
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        Image.asset(
                          'assets/tech company.png',
                          height: MediaQuery.of(context).size.height / 3,
                          width: double.infinity,
                          fit: BoxFit.cover,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
    );
  }

  @override
  void dispose() {
    super.dispose();
    _controller.dispose();
  }
}

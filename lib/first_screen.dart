import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class HomeView extends StatefulWidget {
  @override
  _HomeViewState createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  final GlobalKey<ScaffoldState> _scaffoldKey = new GlobalKey<ScaffoldState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      body: OrientationBuilder(
        builder: (context, orientation) {
          return ListView(
            children: <Widget>[
              Wrap(
                crossAxisAlignment: WrapCrossAlignment.center,
                runAlignment: WrapAlignment.center,
                alignment: WrapAlignment.center,
                runSpacing: 10.0,
                spacing: 10.0,
                children: <Widget>[
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      children: <Widget>[
                        SizedBox(
                          height: MediaQuery.of(context).size.height * 0.1,
                        ),
                        Image.asset(
                          "assets/amazing_logo.png",
                          height: 125.0,
                          width: 125.0,
                        ),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Text(
                            'AMAZING GLOVES',
                            style: GoogleFonts.quicksand(
                              textStyle: Theme.of(context)
                                  .textTheme
                                  .headlineLarge!
                                  .copyWith(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 30.0,
                                  ),
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Text(
                            "Gloves Available In Natural Rubber Latex.",
                            textAlign: TextAlign.center,
                            style: Theme.of(context).textTheme.headlineMedium,
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(
                            top: 10.0,
                            bottom: 10.0,
                            left: 20.0,
                            right: 20.0,
                          ),
                          child: Text(
                            "Amazing rubber products are specialist manufacturers and distributors of a wide range of high quality, high performance medical disposable gloves available in Natural Rubber Latex. With the support of expert professionals we rely on our advanced manufacturing unit to produce high quality Medical Disposable Latex Gloves.",
                            textAlign: TextAlign.center,
                            style:
                                Theme.of(context).textTheme.bodyMedium!.copyWith(
                                      fontSize: 20.0,
                                      height: 1.8,
                                      fontWeight: FontWeight.w300,
                                    ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              _buildFeatureOne(),
              _buildFeatureTwo(orientation),
              _buildFeatureThree(),
              _buildFeatureFour(orientation),
              Padding(
                padding: const EdgeInsets.all(12.0),
                child: Column(
                  children: <Widget>[
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Text(
                        'Medical Disposable Latex Gloves',
                        style: GoogleFonts.quicksand(
                          textStyle:
                              Theme.of(context).textTheme.headlineLarge!.copyWith(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 18.0,
                                  ),
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Text(
                        "GLOVES AVAILABLE IN NATURAL RUBBER LATEX",
                        textAlign: TextAlign.center,
                        style: Theme.of(context)
                            .textTheme
                            .headlineMedium!
                            .copyWith(color: Colors.grey),
                      ),
                    ),
                    SizedBox(
                      height: 20,
                    ),
                  ],
                ),
              ),
              Container(
                color: Colors.grey.withOpacity(0.1),
                child: Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: <Widget>[
                      Row(
                        children: <Widget>[
                          Text(
                            "2022 ",
//                            style: Theme.of(context).textTheme.headlineLarge,
                          ),
                          // Icon(
                          //   Icons.copyright,
                          //   size: 16.0,
                          // ),
                          Text(
                            " amazinggloves",
//                            style: Theme.of(context).textTheme.headlineLarge,
                          ),
                        ],
                      ),
//                       Row(
//                         children: [
//                           FlatButton(
//                             onPressed: () {},
//                             child: Text(
//                               "Terms",
// //                              style: Theme.of(context).textTheme.headlineLarge,
//                             ),
//                           ),
//                           FlatButton(
//                             onPressed: () {},
//                             child: Text(
//                               "Privacy",
// //                              style: Theme.of(context).textTheme.headlineLarge,
//                             ),
//                           ),
//                         ],
//                       ),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildFeatureOne() {
    return Container(
      color: Colors.grey.shade100,
      child: Wrap(
        crossAxisAlignment: WrapCrossAlignment.center,
        runAlignment: WrapAlignment.center,
        alignment: WrapAlignment.center,
        runSpacing: 10.0,
        spacing: 10.0,
        children: <Widget>[
          Container(
            width: MediaQuery.of(context).size.height * 0.5,
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  // Padding(
                  //   padding: const EdgeInsets.all(8.0),
                  //   child: Text(
                  //     "Latex Surgical Gloves",
                  //     textAlign: TextAlign.center,
                  //     style: Theme.of(context)
                  //         .textTheme
                  //         .bodyText1!
                  //         .copyWith(fontSize: 15.0, color: Colors.grey),
                  //   ),
                  // ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text(
                      "Latex Surgical Gloves",
                      style: Theme.of(context).textTheme.headlineMedium!.copyWith(
                          fontSize: 30,
                          fontWeight: FontWeight.bold,
                          color: Colors.black),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text(
                      "Surgical gloves are disposable gloves that are used during medical operations to prevent any kind of contamination between the physician or surgeon and the patient.",
                      style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                            fontSize: 18.0,
                            height: 1.8,
                            fontWeight: FontWeight.w300,
                          ),
                    ),
                  )
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Image.asset(
              'assets/surgical_gloves.png',
              fit: BoxFit.contain,
              height: MediaQuery.of(context).size.height * 0.6,
              width: double.infinity,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFeatureTwo(Orientation orientation) {
    return Wrap(
      crossAxisAlignment: WrapCrossAlignment.center,
      runAlignment: WrapAlignment.center,
      alignment: WrapAlignment.center,
      runSpacing: 10.0,
      spacing: 10.0,
      children: <Widget>[
        Container(
          width: MediaQuery.of(context).size.height * 0.5,
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(
                    "Nitrile Examination Gloves",
                    style: Theme.of(context).textTheme.headlineMedium!.copyWith(
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                        color: Colors.black),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(
                    "Features: Soft Textured fingertips Comfortable and lightweight design Latex Free gloves with highest chemical and puncture resistance",
                    style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                          fontSize: 18.0,
                          height: 1.8,
                          fontWeight: FontWeight.w300,
                        ),
                  ),
                )
              ],
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Image.asset('assets/nitrile_examination.png',
              fit: BoxFit.contain,
              height: MediaQuery.of(context).size.height * 0.6,
              width: double.infinity),
        ),
      ],
    );
  }

  Widget _buildFeatureThree() {
    return Container(
      color: Colors.grey.withOpacity(0.1),
      child: Wrap(
        crossAxisAlignment: WrapCrossAlignment.center,
        runAlignment: WrapAlignment.center,
        alignment: WrapAlignment.center,
        runSpacing: 10.0,
        spacing: 10.0,
        children: <Widget>[
          Container(
            width: MediaQuery.of(context).size.height * 0.5,
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text(
                      "Latex Examination Gloves",
                      style: Theme.of(context).textTheme.headlineMedium!.copyWith(
                          fontSize: 30,
                          fontWeight: FontWeight.bold,
                          color: Colors.black),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text(
                      "Amazing Latex Examination gloves are manufactured from premium quality, natural rubber latex and are pre-powdered with low protein absorbable using powder USP.",
                      style: Theme.of(context).textTheme.bodySmall!.copyWith(
                            fontSize: 18.0,
                            height: 1.8,
                            fontWeight: FontWeight.w300,
                          ),
                    ),
                  )
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Image.asset(
              'assets/latex_examination.png',
              fit: BoxFit.contain,
              height: MediaQuery.of(context).size.height * 0.4,
              width: double.infinity,
            ),
          ),
          SizedBox(height: 20,),
        ],
      ),
    );
  }

  Widget _buildFeatureFour(Orientation orientation) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 20),
      color: Color(0xff007C88),
      child: Wrap(
              crossAxisAlignment: WrapCrossAlignment.center,
              runAlignment: WrapAlignment.center,
              alignment: WrapAlignment.center,
              runSpacing: 10.0,
              spacing: 10.0,
              children: <Widget>[
                Container(
                  width: MediaQuery.of(context).size.height * 0.5,
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Text(
                            "Quality Procedures Are Strictly Followed",
                            style: Theme.of(context)
                                .textTheme
                                .headlineMedium!
                                .copyWith(
                                    fontSize: 30,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Text(
                            "Our company is located at Plot No: 43A, Rubber Park, Irapuram, Perumbavoor, Ernakulam, Kerala, India. The Quality procedures are strictly followed at our firm.",
                            style:
                                Theme.of(context).textTheme.bodySmall!.copyWith(
                                      fontSize: 18.0,
                                      height: 1.8,
                                      color: Colors.white,
                                      fontWeight: FontWeight.w300,
                                    ),
                          ),
                        )
                      ],
                    ),
                  ),
                ),
              ],
            ),
    );
  }
}

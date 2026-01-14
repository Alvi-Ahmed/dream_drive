import 'package:car_selector/main.dart';
import 'package:flutter/material.dart';

class CustomSplashScreen extends StatefulWidget {
  @override
  _CustomSplashScreenState createState() => _CustomSplashScreenState();
}

class _CustomSplashScreenState extends State<CustomSplashScreen> {
  @override
  void initState() {
    super.initState();

    Future.delayed(Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
            builder: (context) => MyHomePage(
                  title: "Dream Drive Finder",
                )),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: <Widget>[
            Text(
              "Dream Drive Finder",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Image.asset(
                'assets/splash.jpeg',
                width: 200, // Resize the image to 100x100

                height: 200,

                fit: BoxFit.cover,
              ),
            ),
            SizedBox(
              height: 80,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                ClipRRect(
                  child: Image.asset(
                    'assets/flutterp.png',
                    width: 120, // Resize the image to 100x100

                    height: 100,

                    fit: BoxFit.fill,
                  ),
                ),
                ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: Image.asset(
                    'assets/gemini.png',
                    width: 120, // Resize the image to 100x100

                    height: 90,

                    fit: BoxFit.fill,
                  ),
                ),
              ],
            ), // Replace with your logo
          ],
        ),
      ),
    );
  }
}

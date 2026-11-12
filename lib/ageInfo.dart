import 'package:clone/homeScreen.dart';
import 'package:flutter/material.dart';
import 'package:clone/custom_widgets.dart';

class ageInfo extends StatefulWidget {
  const ageInfo({super.key});

  @override
  State<ageInfo> createState() => _ageInfo();
}

class _ageInfo extends State<ageInfo> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromARGB(255, 217, 54, 54),
      body: Container(
        child: Column(
          children: [
            space(250),
            Center(
              child: Text(
                "How old are you ?",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 30,
                  fontWeight: FontWeight(350),
                ),
                textAlign: TextAlign.center,
              ),
            ),
            space(25),
            Padding(
              padding: EdgeInsetsGeometry.only(right: 10, left: 10),
              child: Row(
                children: [
                  Container(
                    width: 175,
                    height: 50,
                    child: TextFormField(
                      decoration: InputDecoration(
                        hint: Text(
                          "Month",
                          style: TextStyle(color: Colors.white70, fontSize: 18),
                          textAlign: TextAlign.center,
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderSide: BorderSide(color: Colors.white60),
                          borderRadius: BorderRadius.circular(20),
                        ),
                      ),
                    ),
                  ),
                  Container(width: 15),
                  Container(
                    width: 175,
                    height: 50,
                    child: TextFormField(
                      decoration: InputDecoration(
                        hint: Text(
                          "Year",
                          style: TextStyle(color: Colors.white70, fontSize: 18),
                          textAlign: TextAlign.center,
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderSide: BorderSide(color: Colors.white60),
                          borderRadius: BorderRadius.circular(20),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            space(25),
            Center(
              child: Text(
                "Your birth month and year are stored only on your device to personalize privacy and ad preference. This information is never shared ",
                style: TextStyle(color: Colors.white54),
                textAlign: TextAlign.center,
              ),
            ),
            space(35),
            ElevatedButton.icon(
              onPressed: () {
                Navigator.push(context, MaterialPageRoute(builder: (context)=> homeScreen()));
              },
              label: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(100),
                ),
                child: Icon(Icons.arrow_forward, color: Colors.red),
              ),
              style: ElevatedButton.styleFrom(
                shape: CircleBorder(),
                minimumSize: Size(55, 55),
                shadowColor: Colors.black45,
              ),
            ),
            space(235),
            Text.rich(
              textAlign: TextAlign.center,
              TextSpan(
                children: [
                  TextSpan(
                    text: "By Continuing, you are indicationg that you accept our ",
                    style: TextStyle(color: Colors.white54),
                  ),
                  TextSpan(
                    text: "Terms of Service ",
                    style: TextStyle(
                      color: Colors.white60,
                      decoration: TextDecoration.underline,
                      decorationColor: Colors.white60,
                    ),
                  ),
                  TextSpan(
                    text: "and ",
                    style: TextStyle(color: Colors.white54),
                  ),
                  TextSpan(
                    text: "Privacy Policy ",
                    style: TextStyle(
                      color: Colors.white60,
                      decoration: TextDecoration.underline,
                      decorationColor: Colors.white60,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

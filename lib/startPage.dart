import 'package:clone/login.dart';
import 'package:flutter/material.dart';
import 'package:clone/custom_widgets.dart';

class startPage extends StatefulWidget {
  const startPage({super.key});

  @override
  State<startPage> createState() => _startPage();
}

class _startPage extends State<startPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromARGB(255, 217, 54, 54),
      body: Container(
        child: Padding(
          padding: const EdgeInsets.only(top: 250.0),
          child: Center(
            child: Column(
              children: [
                Text(
                  "Welcome to",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 25,
                    fontWeight: FontWeight(205),
                  ),
                ),
                Container(child: Image.asset("images/pokedex.jpg")),
                space(35),
                Text(
                  "dataDex is a beautifully designed Pokedex for everyone to use",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight(305),
                  ),
                  textAlign: TextAlign.center,
                ),
                space(25),
                Text(
                  "Let's get you Started!",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight(305),
                  ),
                  textAlign: TextAlign.center,
                ),
                space(50),
                ElevatedButton.icon(onPressed: (){
                  Navigator.push(context , MaterialPageRoute(builder: (context) =>login()));
                },
                    label: Container(
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(100)
                        ),
                        child: Icon(Icons.arrow_forward,color: Colors.red,)),
                    style:  ElevatedButton.styleFrom(
                      shape: CircleBorder(),
                      minimumSize: Size(55, 55),
                      shadowColor: Colors.black45,
                    )
                ),
              ],
            ),
          ),
        ),
      ),
      //Pokemon Anime
    );
  }
}

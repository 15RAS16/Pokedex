import 'package:clone/ageInfo.dart';
import 'package:flutter/material.dart';
import 'package:clone/signUp.dart';
import 'package:clone/ageInfo.dart';

class login extends StatefulWidget {
  login({super.key});

  @override
  State<login> createState() => _login();
}

class _login extends State<login> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color.fromARGB(255, 217, 54, 54),
        title: Center(child: Image.asset("images/pokedex.jpg")),
      ),
      backgroundColor: Color.fromARGB(255, 217, 54, 54),
      body: Center(
        child: Container(
          height: 536,
          width: 400,
          decoration: BoxDecoration(color: Color.fromARGB(255, 217, 54, 54)),
          child: Column(
            children: [
              Center(
                child: Padding(
                  padding: const EdgeInsets.only(
                    left: 18.0,
                    right: 18,
                    top: 25,
                    bottom: 5,
                  ),
                  child: TextFormField(
                    obscureText: false,
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: Colors.white,
                      hintText: "Enter Username",
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.grey),
                        borderRadius: BorderRadius.circular(5),
                      ),
                    ),
                  ),
                ),
              ),
              Center(
                child: Padding(
                  padding: const EdgeInsets.only(
                    left: 18.0,
                    right: 18.0,
                    top: 5,
                  ),
                  child: TextFormField(

                    obscureText: true,
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: Colors.white,
                      hintText: "Enter Password",
                      prefixIcon: Icon(Icons.lock),
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.grey),
                        borderRadius: BorderRadius.circular(5),
                      ),
                    ),
                  ),
                ),
              ),
              Row(
                children: [
                  Center(
                    child: TextButton(
                      onPressed: () {},
                      child: Text(
                        "Forgot Password ?",
                        textAlign: TextAlign.start,
                        style: TextStyle(
                          color: Colors.white,
                          decoration: TextDecoration.underline,
                        ),
                      ),
                    ),
                  ),
                  Container(width: 180,),
                  Center(
                    child: TextButton(
                      onPressed: () {
                        Navigator.push(context, MaterialPageRoute(builder: (context) => signUp()));
                      },
                      child: Text(
                        "Sign Up",
                        textAlign: TextAlign.start,
                        style: TextStyle(
                          color: Colors.white,
                          decoration: TextDecoration.underline,
                        ),
                      ),
                    ),
                  ),
                ],

              ),
              Container(
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context)=>ageInfo()));
                  },
                  child: Text(
                    "LOGIN",
                    style: TextStyle(color: Colors.black, fontSize: 25),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    minimumSize: Size(280, 50),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(9),
                    ),
                  ),
                ),
              ),
              Container(height: 15),
              Container(
                child: Text(
                  "---------------------- OR ----------------------",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                  ),
                ),
              ),
              Container(height: 20),
              Center(
                child: ElevatedButton(
                  onPressed: () {},
                  child: Row(
                    children: [
                      Container(child: Image.asset("images/src2.png")),
                      Container(width: 10),
                      Text(
                        "Continue With Google",
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 19,
                          fontWeight: FontWeight.bold,
                          fontFamily: "Raleway",
                        ),
                      ),
                    ],
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white70,
                    minimumSize: Size(150, 50),
                    maximumSize: Size(300, 50),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(9),
                    ),
                  ),
                ),
              ),
              Container(height: 10),
              Center(
                child: ElevatedButton(
                  onPressed: () {},
                  child: Row(
                    children: [
                      Container(child: Image.asset("images/apple.png")),
                      Container(width: 10),
                      Text(
                        "Continue With Apple",
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 19,
                          fontWeight: FontWeight.bold,
                          fontFamily: "Raleway",
                        ),
                      ),
                    ],
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white70,
                    minimumSize: Size(150, 50),
                    maximumSize: Size(300, 50),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(9),
                    ),
                  ),
                ),
              ),
              Container(height: 10),
              Center(
                child: ElevatedButton(
                  onPressed: () {},
                  child: Row(
                    children: [
                      Container(child: Image.asset("images/face.png")),
                      Container(width: 10),
                      Text(
                        "Continue With Facebook",
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 19,
                          fontWeight: FontWeight.bold,
                          fontFamily: "Raleway",
                        ),
                      ),
                    ],
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white70,
                    minimumSize: Size(150, 50),
                    maximumSize: Size(300, 50),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(9),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

import 'package:clone/ageInfo.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:clone/auth.dart';
import 'package:flutter/material.dart';
import 'package:clone/ageInfo.dart';
import 'package:clone/custom_widgets.dart';

class signUp extends StatefulWidget {
  signUp({super.key});

  @override
  State<signUp> createState() => _signUp();
}

class _signUp extends State<signUp> {
  String? errorMessage = '';
  bool isLogin = true;
  final TextEditingController _controllerEmail = TextEditingController();
  final TextEditingController _controllerPassword = TextEditingController();

  Future<void> signInWithEmailAndPassword() async {
    try {
      await Auth().signInWithEmailAndPassword(
        email: _controllerEmail.text,
        password: _controllerPassword.text,
      );
    } on FirebaseAuthException catch (e) {
      setState(() {
        errorMessage = e.message;
      });
    }
  }

  Future<void> createUserWithEmailAndPassword() async {
    try {
      await Auth().createUserWithEmailAndPassword(
        email: _controllerEmail.text,
        password: _controllerPassword.text,
      );
      if (!mounted) return;
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => ageInfo()),
      );
    } on FirebaseAuthException catch (e) {
      setState(() {
        errorMessage = e.message;
      });
    }
  }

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
                    controller: _controllerEmail,
                    obscureText: false,
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: Colors.white,
                      hintText: "Enter Email",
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
                    controller: _controllerPassword,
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
              space(55),
              Container(
                child: ElevatedButton(
                  onPressed: () {
                    createUserWithEmailAndPassword();
                  },
                  child: Text(
                    "Sign Up",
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

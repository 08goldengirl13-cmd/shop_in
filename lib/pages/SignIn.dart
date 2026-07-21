import 'package:flutter/material.dart';

import 'SignUp.dart';

class SignedIn extends StatelessWidget {
   SignedIn({super.key});

  @override
  Widget build(BuildContext context) {
  final  TextEditingController emailController = TextEditingController();
  final  TextEditingController passwordController = TextEditingController();

    return Scaffold(
      backgroundColor: Color(0xffffe9d6),
body: Center(
  child: Padding(
    padding: const EdgeInsets.all(15.0),
    child: Column(
      mainAxisAlignment: .center,
      crossAxisAlignment: .start,
      children: [
        Text("Sign In", style: TextStyle(
          color: Color(0xff151581), fontSize: 35,
        ),),
        Padding(
          padding: const EdgeInsets.all(15.0),
          child: TextField(
            decoration: InputDecoration(
              labelText: "Email",
              labelStyle: TextStyle(fontWeight: FontWeight.bold),
              focusedBorder: UnderlineInputBorder(
                borderSide: BorderSide(color: Color(0xFF2C2C4E), width: 2.0),
              )

            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(15.0),
          child: TextField(
            decoration: InputDecoration(
              labelText: "Password",
              labelStyle: TextStyle(fontWeight: FontWeight.bold),
              focusedBorder: UnderlineInputBorder(
                borderSide: BorderSide(color: Color(0xFF2C2C4E), width: 2.0),
              )
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(15.0),
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              fixedSize: Size(500, 50),
              backgroundColor: Color(0xff3d3dc1),
              foregroundColor: Colors.white,// Oddiy Color qiymati
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            onPressed: () {},
            child: Text(
              "Sign In",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 0, horizontal: 15),
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              fixedSize: Size(500, 50),
              backgroundColor: Color(0xfffde7d4),
              foregroundColor: Color(0xff3d3dbf),// Oddiy Color qiymati
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
                side: BorderSide(color: Color(0xff3d3dbf),
                width: 1, )
              ),
            ),
            onPressed: () {},
            child: Text(
              "Sign In with Facebook",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("Don't have an account?",),
              TextButton(onPressed: (){
                Navigator.push(context, MaterialPageRoute(builder: (context) => SignupPage()));
              }, child: Text("Sign Up", style: TextStyle(color: Color(
                  0xff3d3dbf)),))
            ],
          ),
        )
      ],
    ),
  ),
),
    );
  }
}

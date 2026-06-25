import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

final _formKey = GlobalKey<FormState>();
final TextEditingController emailController = TextEditingController();
final TextEditingController passwordController = TextEditingController();

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(backgroundColor: Color.fromRGBO(237, 241, 243, 1),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 10),
            Center(child: Image.asset("assets/images/logo.png")),
            SizedBox(height: 15),
            Text(
              "Sign in to your \nAccount",
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.w900,
                fontFamily: 'Inter',
              ),
            ),
            SizedBox(height: 6),
            Text(
              "Enter your email and password to log in ",
              style: TextStyle(
                fontSize: 12,
                fontFamily: 'Inter',
                color: Colors.grey,
              ),
            ),

            SizedBox(height: 25),
            Form(key: _formKey, child: Padding(
              padding: const EdgeInsets.only(right: 25),
              child: Column(
                children: [
                  Container(
                    height: 50,
                    width: MediaQuery.of(context).size.width,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: TextFormField(
                      controller: emailController,
                      decoration: InputDecoration(
                        hintText: "Loisbecket@gmail.com",
                        border: OutlineInputBorder(
                          borderSide: BorderSide.none
                        )
                      ),
                      validator: (value){
                        if (value == null || value.isEmpty){
                          return "Please enter your email address";
                        }
                        if (!value.contains('@')) {
                          return "Please enter valid email";
                        }
                        return null;
                      },

                    ),
                  ),
                  SizedBox(height: 10,),

                  Container(
                    height: 50,
                    width: MediaQuery.of(context).size.width,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: TextFormField(
                      controller: passwordController,
                      decoration: InputDecoration(
                          hintText: "******",
                          hintStyle: TextStyle(color: Colors.black),
                          border: OutlineInputBorder(
                              borderSide: BorderSide.none
                          )
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "Please enter a password";
                        }
                        if (value.length < 6) {
                          return "Password must be contains 6 characters";
                        }
                        return null;
                      },

                    ),
                  ),
                ],
              ),



            )),

          ],
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:insta_clone/Screens/login/loginscreen.dart';
import 'package:insta_clone/Widgets/uihelper.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  TextEditingController emailController = TextEditingController();

  TextEditingController passwordController = TextEditingController();

  TextEditingController usernameController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              UiHelper.customImage(
                imgurl: "instagram.png",
                height: 200,
                width: 210,
              ),
              SizedBox(height: 5),
              UiHelper.customerTextField(
                controller: emailController,
                text: "Email",
                tohide: false,
                textinputtype: TextInputType.emailAddress,
              ),
              SizedBox(height: 10),
              UiHelper.customerTextField(
                controller: passwordController,
                text: "Password",
                tohide: true,
                textinputtype: TextInputType.visiblePassword,
              ),
              SizedBox(height: 10),
              UiHelper.customerTextField(
                controller: usernameController,
                text: "Username",
                tohide: false,
                textinputtype: TextInputType.text,
              ),
              SizedBox(height: 30),
              UiHelper.customButton(callback: () {}, buttonname: "Sign Up"),
              SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Already have an Account?",
                    style: TextStyle(color: Colors.grey, fontSize: 15),
                  ),
                  UiHelper.customTextButton(
                    callback: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: ((context) => LoginScreen()),
                        ),
                      );
                    },
                    text: "Sign In",
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

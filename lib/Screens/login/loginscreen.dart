import 'package:flutter/material.dart';
import 'package:insta_clone/Screens/Signup/signupscreen.dart';
import 'package:insta_clone/Screens/bottomnav/bottomnav.dart';
import 'package:insta_clone/Widgets/uihelper.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  TextEditingController emailController = TextEditingController();

  TextEditingController passwordController = TextEditingController();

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
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Padding(
                    padding: EdgeInsets.only(right: 20),
                    child: UiHelper.customTextButton(
                      text: "Forget password?",
                      callback: () {},
                    ),
                  ),
                ],
              ),
              SizedBox(height: 10),
              UiHelper.customButton(
                callback: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: ((context) => BottomNavScreen()),
                    ),
                  );
                },
                buttonname: "Log In",
              ),
              SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  UiHelper.customImage(
                    imgurl: "facebooklogo.png",
                    height: 16,
                    width: 16,
                  ),
                  UiHelper.customTextButton(
                    text: "Log In with Facebook",
                    callback: () {},
                  ),
                ],
              ),
              SizedBox(height: 10),
              Text(
                "OR",
                style: TextStyle(fontSize: 12, fontWeight: FontWeight.w400),
              ),
              SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Don't have an account?",
                    style: TextStyle(fontSize: 14, color: Colors.white),
                  ),
                  UiHelper.customTextButton(
                    text: "Sign Up",
                    callback: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: ((context) => SignUpScreen()),
                        ),
                      );
                    },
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

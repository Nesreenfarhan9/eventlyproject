import 'package:flutter/material.dart';
import 'package:test_ii/auth/register_screen.dart';
import 'package:test_ii/widgets/default_elevated_button.dart';
import 'package:test_ii/widgets/default_text_form_field.dart';

class LoginScreen extends StatefulWidget {
  static const String routeNamed = "/login";

  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  void login() {
  if(formKey.currentState!.validate()){

  }
}


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Form(
            key: formKey,
          
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(
                    "assets/images/Logo.png",
                    height: MediaQuery.sizeOf(context).height * 0.2,
                    fit: BoxFit.fill,
                  ),
                  SizedBox(height: 24),
                  DefaultTextFormField(
                    controller: emailController,
                    hintText: "Email",
                    prefixIconImageNamed: "email",
                    validator: (value) {
                      if (value == null || value.length < 5) {
                        return " invalid email";
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 24),
                  DefaultTextFormField(
                    controller: passwordController,
                    hintText: "Password",
                    prefixIconImageNamed: "password",
                    validator: (value) {
                      if (value == null || value.length < 8) {
                        return "password can not be less than 8 character";
                      }
                      return null;
                    },
                    isPassword: true,
                  ),
                  SizedBox(height: 24),
                  DefaultElevatedButton(lable: "Login", onpressed: login),
                  SizedBox(height: 2),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "Don’t Have Account ?",
                        style: Theme.of(context).textTheme.bodyLarge,
                      ),
                      TextButton(
                        onPressed: () =>Navigator.of(context).pushNamed(RegisterScreen.routeNamed),
                        child: Text(" Create Account"),
                      ),
                    ],
                  ),
                ],
              ),
           
          ),
        ),
      ),
    );
  }
}


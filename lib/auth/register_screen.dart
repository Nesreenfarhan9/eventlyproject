import 'package:flutter/material.dart';
import 'package:test_ii/auth/login_screen.dart';
import 'package:test_ii/widgets/default_elevated_button.dart';
import 'package:test_ii/widgets/default_text_form_field.dart';

class RegisterScreen extends StatefulWidget {
  static const String routeNamed = "/register";

  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  TextEditingController emailController = TextEditingController();
  TextEditingController nameController = TextEditingController();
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
                    controller: nameController,
                     hintText: "Name", 
                      prefixIconImageNamed: "name", validator: (value) {
                      if (value == null || value.length < 3) {
                        return " invalid name";
                      }
                      return null;
                    },),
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
                  DefaultElevatedButton(lable: "Create Account", onpressed: login),
                  SizedBox(height: 2),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "Already Have Account ?",
                        style: Theme.of(context).textTheme.bodyLarge,
                      ),
                      TextButton(
                        onPressed: () => Navigator.of(context).pushNamed(LoginScreen.routeNamed),
                        child: Text("Login"),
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
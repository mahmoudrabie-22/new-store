import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:new_store_app/constant.dart';
import 'package:new_store_app/data/logic/cubit/product_cubit.dart';
import 'package:new_store_app/data/model/user.dart';
import 'package:new_store_app/service/api_service.dart';
import 'package:new_store_app/views/home_screen.dart';
import 'package:new_store_app/widgets/custom_button.dart';
import 'package:new_store_app/widgets/custom_text_field.dart';

class SignInScreen extends StatefulWidget {
  SignInScreen({super.key});

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  String? email;

  String? password;

  GlobalKey<FormState> formKey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Form(
        key: formKey,
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10.0),
            child: Column(
              children: [
                Image.asset('assets/logo.png'),
                SizedBox(height: 40),

                Text(
                  "STORE APP",
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                    fontFamily: 'pacifico',
                  ),
                ),
                SizedBox(height: 40),

                SizedBox(
                  width: double.infinity,
                  child: Text(
                    "Login",
                    style: TextStyle(color: Colors.black, fontSize: 22),
                  ),
                ),
                customTextField(
                  hint: "Email",
                  onChanged: (value) => email = value,
                ),
                SizedBox(height: 10),
                customTextField(
                  obsecure: true,
                  hint: "Password",
                  onChanged: (value) => password = value,
                ),
                SizedBox(height: 40),
                CustomButton(
                  text: "Sign In",
                  onTap: () {
                    User user = User(email: email!, password: password!);
                    if (formKey.currentState!.validate()) {
                      if (User.users.contains(user)) {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (context) {
                              return HomeScreen();
                            },
                          ),
                        );
                      }
                    }
                  },
                ),
                SizedBox(height: 10),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "You dont\'t have an account ? ",
                      style: TextStyle(color: Colors.black),
                    ),
                    GestureDetector(
                      onTap: () {
                        Navigator.pop(context);
                      },
                      child: Text(
                        "Register",
                        style: TextStyle(color: Color.fromARGB(255, 0, 8, 113)),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 40),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

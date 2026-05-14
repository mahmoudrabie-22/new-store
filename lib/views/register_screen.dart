import 'package:flutter/material.dart';
import 'package:new_store_app/constant.dart';
import 'package:new_store_app/data/model/user.dart';
import 'package:new_store_app/views/signin_screen.dart';
import 'package:new_store_app/widgets/custom_button.dart';
import 'package:new_store_app/widgets/custom_text_field.dart';

class RegisterScreen extends StatefulWidget {
  RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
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
                    "SignUp",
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
                  text: "Register",
                  onTap: () {
                    if (formKey.currentState!.validate()) {
                      User user = User(email: email!, password: password!);

                      if (User.users.contains(user)) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('user is exist'),
                            backgroundColor: Colors.red,
                          ),
                        );
                      } else {
                        User.users.add(user);
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (context) {
                              return SignInScreen();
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
                      "Already have an account ? ",
                      style: TextStyle(color: Colors.black),
                    ),
                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) {
                              return SignInScreen();
                            },
                          ),
                        );
                      },
                      child: Text(
                        "Login",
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

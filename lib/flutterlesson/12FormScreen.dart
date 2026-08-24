import 'package:flutter/material.dart';

class FormScreen extends StatelessWidget {
  FormScreen({super.key});
  final usernameController = TextEditingController();
  final phoneController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Sign UP')),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Form(
                child: Wrap(
                  children: [
                    TextFormField(
                      controller: usernameController,
                      decoration: InputDecoration(hintText: "Username"),
                    ),
                    TextFormField(
                      controller: phoneController,
                      decoration: InputDecoration(hintText: "Phone"),
                    ),
                    TextFormField(
                      controller: passwordController,
                      obscureText: true,
                      decoration: InputDecoration(hintText: "Password"),
                    ),
                    TextFormField(
                      controller: confirmPasswordController,
                      obscureText: true,
                      decoration: InputDecoration(hintText: "Confirm Password"),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Row(
                        children: [
                          Expanded(
                            child: TextButton(
                              onPressed: () {
                                String username = usernameController.text;
                                String phone = phoneController.text;
                                String password = passwordController.text;
                                String confirmpasword =
                                    confirmPasswordController.text;
                                print('$username');
                                print('$phone');
                                print('$password');
                                print('$confirmpasword');
                              },

                              child: Text("Sign Up"),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

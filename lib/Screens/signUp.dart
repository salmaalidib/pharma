import 'package:flutter/material.dart';
import 'package:pharma/Components/button.dart';
import 'package:pharma/Provider/AuthProvider/auth_provider.dart';
import 'package:pharma/Screens/login.dart';
import 'package:pharma/Components/textField.dart';
import 'package:pharma/Utils/snack_message.dart';
import 'package:provider/provider.dart';

class MyRegister extends StatefulWidget {
  MyRegister({Key? key}) : super(key: key);

  @override
  State<MyRegister> createState() => _MyRegisterState();
}

class _MyRegisterState extends State<MyRegister> {
  final TextEditingController _email = TextEditingController();

  final TextEditingController _password = TextEditingController();

  final TextEditingController _firstName = TextEditingController();

  final TextEditingController _lastName = TextEditingController();

  final TextEditingController _location = TextEditingController();

  @override
  void dispose() {
    _email.clear();
    _password.clear();
    _firstName.clear();
    _lastName.clear();
    _location.clear();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        image: DecorationImage(
            image: AssetImage('assets/signup.jpg'), fit: BoxFit.cover),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
        ),
        body: Stack(
          children: [
            Container(
              padding: EdgeInsets.only(left: 35, top: 3),
              child: Text(
                'Create\n  Account',
                style: TextStyle(
                    color: Color.fromARGB(255, 54, 3, 52),
                    fontSize: 35,
                    fontWeight: FontWeight.w700),
              ),
            ),
            SingleChildScrollView(
              child: Container(
                padding: EdgeInsets.only(
                    top: MediaQuery.of(context).size.height * 0.27),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      margin: EdgeInsets.only(left: 35, right: 35),
                      child: Column(
                        children: [
                          textField(
                            text: 'First Name',
                            isObscure: false,
                            controller: _firstName,
                            icon: Icons.person_2,
                          ),
                          SizedBox(
                            height: 10,
                          ),
                          textField(
                            text: 'Last Name',
                            isObscure: false,
                            controller: _lastName,
                            icon: Icons.person_2,
                          ),
                          SizedBox(
                            height: 10,
                          ),
                          textField(
                            text: 'Email',
                            isObscure: false,
                            controller: _email,
                            icon: Icons.email, // Specify the email icon
                          ),
                          SizedBox(
                            height: 10,
                          ),
                          textField(
                            text: 'password',
                            isObscure: true,
                            controller: _password,
                            icon: Icons.lock,
                          ),
                          SizedBox(
                            height: 10,
                          ),
                          textField(
                            text: 'Pharmacy Location',
                            isObscure: false,
                            controller: _location,
                            icon: Icons.location_city, // Specify the email icon
                          ),
                          SizedBox(
                            height: 30,
                          ),
                          Consumer<AuthenticationProvider>(
                              builder: (context, auth, child) {
                            WidgetsBinding.instance.addPostFrameCallback((_) {
                              if (auth.resMessage != '') {
                                showMessage(
                                    message: auth.resMessage, context: context);
                                auth.clear();
                              }
                            });
                            return customButton(
                              text: 'Register',
                              tap: () {
                                if (_email.text.isEmpty ||
                                    _password.text.isEmpty ||
                                    _firstName.text.isEmpty ||
                                    _lastName.text.isEmpty ||
                                    _location.text.isEmpty) {
                                  showMessage(
                                      message: "All fields are required",
                                      context: context);
                                  auth.clear();
                                } else {
                                  auth.registerUser(
                                      email: _email.text.trim(),
                                      password: _password.text.trim(),
                                      firstName: _firstName.text.trim(),
                                      lastName: _lastName.text.trim(),
                                      location: _location.text.trim(),
                                      context: context);
                                }
                              },
                              context: context,
                              status: auth.isLoading,
                            );
                          }),
                          SizedBox(
                            height: 5,
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              TextButton(
                                onPressed: () {
                                  Navigator.push(context, MaterialPageRoute(
                                      builder: (BuildContext context) {
                                    return MyLogin();
                                  }));
                                },
                                child: Padding(
                                  padding: const EdgeInsets.only(bottom: 7.0),
                                  child: Text(
                                    'Sign In',
                                    textAlign: TextAlign.left,
                                    style: TextStyle(
                                        decoration: TextDecoration.underline,
                                        color: Color(0xff4c505b),
                                        fontSize: 18),
                                  ),
                                ),
                                style: ButtonStyle(),
                              ),
                            ],
                          ),
                          SizedBox(
                            height: 50,
                          )
                        ],
                      ),
                    )
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:pharma/Components/textField.dart';
import 'package:pharma/Provider/AuthProvider/auth_provider.dart';
import 'package:pharma/Screens/signUp.dart';
import 'package:pharma/Components/button.dart';
import 'package:pharma/Utils/snack_message.dart';
import 'package:provider/provider.dart';

class MyLogin extends StatefulWidget {
  const MyLogin({Key? key}) : super(key: key);

  @override
  State<MyLogin> createState() => _MyLoginState();
}

class _MyLoginState extends State<MyLogin> {
  final TextEditingController _email = TextEditingController();
  final TextEditingController _password = TextEditingController();

  @override
  void dispose() {
    _email.clear();
    _password.clear();
    super.dispose();
  }

  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        image: DecorationImage(
            image: AssetImage('assets/Untitled design.png'), fit: BoxFit.cover),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: Stack(
          children: [
            Container(),
            SingleChildScrollView(
              child: Container(
                padding: EdgeInsets.only(
                    top: MediaQuery.of(context).size.height * 0.5),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      margin: EdgeInsets.only(left: 35, right: 35),
                      child: Column(
                        children: [
                          textField(
                            text: 'Email',
                            isObscure: false,
                            controller: _email,
                            icon: Icons.email,
                          ),
                          SizedBox(
                            height: 30,
                          ),
                          textField(
                            text: 'Email',
                            isObscure: true,
                            controller: _password,
                            icon: Icons.password, 
                          ),
                          //   TextField(
                          //     style:
                          //         TextStyle(color: Color.fromARGB(255, 0, 0, 0)),
                          //     decoration: InputDecoration(

                          //         hintText: "Email",
                          //         border: OutlineInputBorder(
                          //           borderRadius: BorderRadius.circular(30),
                          //         )),
                          //   ),
                          //   SizedBox(
                          //     height: 30,
                          //   ),
                          //  TextField(
                          //     style:
                          //         TextStyle(color: Color.fromARGB(255, 0, 0, 0)),
                          //     decoration: InputDecoration(

                          //         hintText: "Password",
                          //         border: OutlineInputBorder(
                          //           borderRadius: BorderRadius.circular(30),
                          //         )),
                          //   ),
                          SizedBox(
                            height: 20,
                          ),
                          Consumer<AuthenticationProvider>(
                              builder: (context, auth, child) {
                            WidgetsBinding.instance.addPostFrameCallback((_) {
                              if (auth.resMessage != '') {
                                showMessage(
                                    message: auth.resMessage, context: context);
                              }
                            });
                            return customButton(
                              text: 'Login',
                              tap: () {
                                if (_email.text.isEmpty ||
                                    _password.text.isEmpty) {
                                  showMessage(
                                      message: "All fields are required",
                                      context: context);
                                } else {
                                  auth.loginUser(
                                      context: context,
                                      email: _email.text.trim(),
                                      password: _password.text.trim());
                                }
                              },
                              status: auth.isLoading,
                              context: context,
                            );
                          })
                          // Row(
                          //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          //   children: [
                          //     Text(
                          //       'Sign in',
                          //       style: TextStyle(
                          //           fontSize: 27, fontWeight: FontWeight.w700),
                          //     ),
                          //     CircleAvatar(
                          //       radius: 30,
                          //       backgroundColor: Color(0xffB1568A),
                          //       child: IconButton(
                          //           color: Colors.white,
                          //           onPressed: () {},
                          //           icon: Icon(
                          //             Icons.arrow_forward,
                          //           )),
                          //     )
                          //   ],
                          // ),
                          ,
                          SizedBox(
                            height: 40,
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              TextButton(
                                onPressed: () {
                                  Navigator.push(context, MaterialPageRoute(
                                      builder: (BuildContext context) {
                                    return MyRegister();
                                  }));
                                },
                                child: Text(
                                  'Sign Up',
                                  textAlign: TextAlign.left,
                                  style: TextStyle(
                                      decoration: TextDecoration.underline,
                                      color: Color(0xff4c505b),
                                      fontSize: 18),
                                ),
                                style: ButtonStyle(),
                              ),
                              TextButton(
                                  onPressed: () {},
                                  child: Text(
                                    'Forgot Password',
                                    style: TextStyle(
                                      decoration: TextDecoration.underline,
                                      color: Color(0xff4c505b),
                                      fontSize: 18,
                                    ),
                                  )),
                            ],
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

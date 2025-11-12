import 'dart:convert';
import 'dart:math';

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:task_manager_app_01/data/models/user_model.dart';
import 'package:task_manager_app_01/data/services/network_caller.dart';
import 'package:task_manager_app_01/data/utils.dart';
import 'package:task_manager_app_01/ui/screens/sign_in_screen.dart';
import 'package:task_manager_app_01/ui/widgets/centered_circular_progress_indicator.dart';
import 'package:task_manager_app_01/ui/widgets/screen_background.dart';
import 'package:task_manager_app_01/ui/widgets/snackbar_message.dart';

import '../controller/auth_controller.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  static const String name = 'sign-up';

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final TextEditingController _emailTEController = TextEditingController();
  final TextEditingController _firstNameTEController = TextEditingController();
  final TextEditingController _lastNameTEController = TextEditingController();
  final TextEditingController _phoneTEController = TextEditingController();
  final TextEditingController _passwordTEController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  bool obscureText = false;
  bool _getSingUpInProgress = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ScreenBackground(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: SingleChildScrollView(
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 80),
                  Text(
                    'Join With Us',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  SizedBox(height: 24),
                  TextFormField(
                    controller: _emailTEController,
                    textInputAction: TextInputAction.next,
                    decoration: InputDecoration(hintText: 'email'),
                    validator: (String? value) {
                      if (value?.isEmpty ?? true) {
                        return "Enter a valid email";
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 8),
                  TextFormField(
                    controller: _firstNameTEController,
                    textInputAction: TextInputAction.next,
                    decoration: InputDecoration(hintText: 'First Name'),
                    validator: (String? value) {
                      if (value?.isEmpty ?? true) {
                        return 'Enter your first name';
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 8),
                  TextFormField(
                    controller: _lastNameTEController,
                    textInputAction: TextInputAction.next,
                    decoration: InputDecoration(hintText: 'Last Name'),
                    validator: (String? value) {
                      if (value?.isEmpty ?? true) {
                        return "Enter your last name";
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 8),
                  TextFormField(
                    controller: _phoneTEController,
                    textInputAction: TextInputAction.next,
                    keyboardType: TextInputType.phone,
                    decoration: InputDecoration(hintText: 'Mobile'),
                    validator: (String? value) {
                      if (value?.trim().isEmpty ?? true) {
                        return "Enter your mobile number";
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 8),
                  TextFormField(
                    controller: _passwordTEController,
                    obscureText: obscureText,
                    textInputAction: TextInputAction.next,
                    keyboardType: TextInputType.phone,
                    decoration: InputDecoration(
                      hintText: 'Password',
                      suffixIcon: IconButton(
                        onPressed: () {
                          setState(() {
                            obscureText = !obscureText;
                          });
                        },
                        icon: Icon(
                          obscureText ? Icons.visibility_off : Icons.visibility,
                        ),
                      ),
                    ),

                    validator: (String? value) {
                      if ((value?.length ?? 0) <= 6) {
                        return "Enter your valid password";
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 16),
                  Visibility(
                    visible: _getSingUpInProgress == false,
                    replacement: CenteredCircularProgressIndicator(),
                    child: ElevatedButton(
                      onPressed: () {
                        _onTapSubmitButton();
                      },
                      child: Icon(Icons.arrow_circle_right_outlined, size: 24),
                    ),
                  ),
                  SizedBox(height: 24),
                  Center(
                    child: RichText(
                      text: TextSpan(
                        text: "Have an account?   ",
                        style: TextStyle(
                          color: Colors.black,
                          fontWeight: FontWeight.w600,
                          letterSpacing: 0.5,
                        ),
                        children: [
                          TextSpan(
                            text: "Sign In",
                            style: TextStyle(
                              color: Colors.green,
                              fontWeight: FontWeight.w700,
                            ),
                            recognizer: TapGestureRecognizer()
                              ..onTap = () {
                                _onTapSignInButton();
                              },
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _onTapSubmitButton() {
    if (_formKey.currentState!.validate()) {
      _signUp();
    }
  }

  void _onTapSignInButton() {
    Navigator.pushReplacementNamed(context, SignInScreen.name);
  }

  Future<void> _signUp() async {
    _getSingUpInProgress = true;
    setState(() {});

    Map<String, String> requestBody = {
      'email': _emailTEController.text.trim(),
      'firstName': _firstNameTEController.text.trim(),
      'lastName': _lastNameTEController.text.trim(),
      'mobile': _phoneTEController.text.trim(),
      'password': _passwordTEController.text,
    };

     NetworkResponse response = await NetworkCaller.postRequest(
      url: Url.signUpUrl,
      body: requestBody,
    );

    if(response.isSuccess){
      Navigator.pushNamed(context, SignInScreen.name);
      showSnackBarMessage(context, 'Registration has been successfully | Please login');
    }else{
      showSnackBarMessage(context, response.errorMessage!);
    }

    _getSingUpInProgress = false;
    setState(() {});
  }

  // Future<void> _signUp() async {
  //   _getSingUpInProgress = true;
  //   setState(() {});
  //
  //   Map<String, dynamic> responseBody = {
  //     'email': _emailTEController.text.trim(),
  //     'firstName': _firstNameTEController.text.trim(),
  //     'lastName': _lastNameTEController.text.trim(),
  //     'mobile': _phoneTEController.text.trim(),
  //     'password': _passwordTEController.text,
  //   };
  //
  //   final Map<String, String> headers = {
  //     'content-Type': 'application/json',
  //     'token': AuthController.accessToken ?? '',
  //   };
  //
  //   final response = await http.post(
  //     Uri.parse(Url.signUpUrl),
  //     body: jsonEncode(responseBody),
  //     headers: headers,
  //   );
  //
  //   if (response.statusCode == 200) {
  //     showSnackBarMessage(
  //       context,
  //       'Registration has been successfully | Please login',
  //     );
  //     log(response.statusCode);
  //     Navigator.pushNamed(context, SignInScreen.name);
  //   }
  //   if (response.statusCode == 400) {
  //     showSnackBarMessage(context, 'UnAuthorized code');
  //   } else {
  //     showSnackBarMessage(
  //       context,
  //       'Something went wrong ${response.statusCode}',
  //     );
  //   }
  //
  //   _getSingUpInProgress = false;
  //   setState(() {});
  // }

  @override
  void dispose() {
    super.dispose();
    _emailTEController.dispose();
    _firstNameTEController.dispose();
    _lastNameTEController.dispose();
    _phoneTEController.dispose();
    _passwordTEController.dispose();
  }
}

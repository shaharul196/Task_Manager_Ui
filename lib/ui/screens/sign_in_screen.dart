import 'dart:convert';

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:task_manager_app_01/data/models/user_model.dart';
import 'package:task_manager_app_01/data/services/network_caller.dart';
import 'package:task_manager_app_01/ui/screens/forgot_password_email_screen.dart';
import 'package:task_manager_app_01/ui/screens/main_navigation_bar_screen.dart';
import 'package:task_manager_app_01/ui/screens/sign_up_screen.dart';
import 'package:task_manager_app_01/ui/widgets/centered_circular_progress_indicator.dart';
import 'package:task_manager_app_01/ui/widgets/screen_background.dart';
import 'package:http/http.dart' as http;
import 'package:task_manager_app_01/ui/widgets/snackbar_message.dart';

import '../../data/utils.dart';
import '../controller/auth_controller.dart';

class SignInScreen extends StatefulWidget {
  const SignInScreen({super.key});

  static const String name = 'sign-in';

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  final TextEditingController _emailTEController = TextEditingController();
  final TextEditingController _passwordTEController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  bool obscureText = false;
  bool _getSignInProgress = false;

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
                  SizedBox(height: 100),
                  Text(
                    'Get Started With',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  SizedBox(height: 24),
                  TextFormField(
                    controller: _emailTEController,
                    textInputAction: TextInputAction.next,
                    decoration: InputDecoration(hintText: 'Email'),
                    validator: (String? value) {
                      if (value?.isEmpty ?? true) {
                        return "Enter a valid email";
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
                    visible: _getSignInProgress == false,
                    replacement: CenteredCircularProgressIndicator(),
                    child: ElevatedButton(
                      onPressed: () {
                        _onTapSubmitButton();
                      },
                      child: Icon(Icons.arrow_circle_right_outlined, size: 24),
                    ),
                  ),
                  SizedBox(height: 48),
                  Center(
                    child: TextButton(
                      onPressed: () {
                        Navigator.pushNamed(
                          context,
                          ForgotPasswordEmailScreen.name,
                        );
                      },
                      child: Text(
                        'Forgot Password ?',
                        style: TextStyle(color: Colors.grey),
                      ),
                    ),
                  ),
                  // SizedBox(height: 8,),
                  Center(
                    child: RichText(
                      text: TextSpan(
                        text: "Don't Have account?   ",
                        style: TextStyle(
                          color: Colors.black,
                          fontWeight: FontWeight.w600,
                          letterSpacing: 0.5,
                        ),
                        children: [
                          TextSpan(
                            text: "Sign Up",
                            style: TextStyle(
                              color: Colors.green,
                              fontWeight: FontWeight.w700,
                            ),
                            recognizer: TapGestureRecognizer()
                              ..onTap = () {
                                _onTapSignUPButton();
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
      // TODO Api call to validate
      _signIn();
    }
  }

  void _onTapSignUPButton() {
    Navigator.pushNamed(context, SignUpScreen.name);
  }

  Future<void> _signIn() async {
    _getSignInProgress = true;
    setState(() {});

    Map<String, String> requestBody = {
      "email": _emailTEController.text.trim(),
      "password": _passwordTEController.text,
    };

     NetworkResponse response = await NetworkCaller.postRequest(
        url: Url.signInUrl,
      body: requestBody,
    );

    if(response.isSuccess){
      UserModel userModel = UserModel.fromJson(response.body!['data']);
      String token = response.body!['token'];
     await AuthController.saveUserData(userModel, token);
      Navigator.pushNamedAndRemoveUntil(
          context, MainNavigationBarScreen.name, (predicate) => false);
      showSnackBarMessage(context, 'Login successfully');
    }else{
      showSnackBarMessage(context, response.errorMessage!);

    }

    _getSignInProgress = false;
    setState(() {});

  }

  // Future<void> _signIn() async {
  //   _getSignInProgress = true;
  //   setState(() {});
  //
  //   final Map<String, String> headers = {
  //     'content-Type': 'application/json',
  //
  //     // 'token': AuthController.accessToken ?? '',
  //   };
  //
  //   final Map<String, dynamic> responseBody = {
  //     "email": _emailTEController.text.trim(),
  //     "password": _passwordTEController.text,
  //   };
  //
  //   final response = await http.post(
  //     Uri.parse(Url.signInUrl),
  //     body: jsonEncode(responseBody),
  //     headers: headers,
  //   );
  //
  //   if (response.statusCode == 200) {
  //     showSnackBarMessage(context, 'Longin successful');
  //     Navigator.pushNamed(context, MainNavigationBarScreen.name);
  //     final decodedJson = jsonDecode(response.body);
  //     String token = decodedJson[_formKey];
  //     // await AuthController.saveUserData(token);
  //   } else if (response.statusCode == 401) {
  //     showSnackBarMessage(context, 'Login failed');
  //   } else {
  //     showSnackBarMessage(
  //       context,
  //       'Something went wrong ${response.statusCode}',
  //     );
  //   }
  //
  //   _getSignInProgress = false;
  //   setState(() {});
  // }

  @override
  void dispose() {
    super.dispose();
    _emailTEController.dispose();
    _passwordTEController.dispose();
  }
}

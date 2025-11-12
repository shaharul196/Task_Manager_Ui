import 'package:flutter/material.dart';
import 'package:task_manager_app_01/ui/screens/add_new_task_screen.dart';
import 'package:task_manager_app_01/ui/screens/change_password_screen.dart';
import 'package:task_manager_app_01/ui/screens/main_navigation_bar_screen.dart';
import 'package:task_manager_app_01/ui/screens/pin_verification_screen.dart';
import 'package:task_manager_app_01/ui/screens/sign_in_screen.dart';
import 'package:task_manager_app_01/ui/screens/sign_up_screen.dart';
import 'package:task_manager_app_01/ui/screens/update_profile_screen.dart';

import 'ui/screens/forgot_password_email_screen.dart';
import 'ui/screens/splash_screen.dart';

class TaskManagerApp extends StatelessWidget {
  const TaskManagerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      theme: ThemeData(
        textTheme: TextTheme(
          titleLarge: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.w700,
          ),
        ),
        inputDecorationTheme: InputDecorationTheme(
          hintStyle: TextStyle(color: Colors.grey),
          filled: true,
          fillColor: Colors.white,
          contentPadding: EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 12,
          ),
          border: OutlineInputBorder(borderSide: BorderSide.none),
          focusedBorder: OutlineInputBorder(
            borderSide: BorderSide.none,
          ),
          enabledBorder: OutlineInputBorder(
            borderSide: BorderSide.none,
          ),
          errorBorder: OutlineInputBorder(borderSide: BorderSide.none),
        ),

        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            fixedSize: Size.fromWidth(double.maxFinite),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
            backgroundColor: Colors.green,
            foregroundColor: Colors.white,
          ),
        ),

        floatingActionButtonTheme: FloatingActionButtonThemeData(
          backgroundColor: Colors.green,
          foregroundColor: Colors.white,
        )
      ),

      home: SplashScreen(),
      initialRoute: SplashScreen.name,

      onGenerateRoute: (RouteSettings settings) {
        late Widget screen;
        if (settings.name == SplashScreen.name) {
          screen = SplashScreen();
        } else if (settings.name == SignUpScreen.name) {
          screen = SignUpScreen();
        }else if (settings.name == SignInScreen.name) {
          screen = SignInScreen();
        }else if (settings.name == ForgotPasswordEmailScreen.name) {
          screen = ForgotPasswordEmailScreen();
        }else if (settings.name == PinVerificationScreen.name) {
          screen = PinVerificationScreen();
        }else if (settings.name == ChangePasswordScreen.name) {
          screen = ChangePasswordScreen();
        }else if (settings.name == MainNavigationBarScreen.name) {
          screen = MainNavigationBarScreen();
        }else if (settings.name == AddNewTaskScreen.name) {
          screen = AddNewTaskScreen();
        }else if (settings.name == UpdateProfileScreen.name) {
          screen = UpdateProfileScreen();
        }

        return MaterialPageRoute(builder: (ctx) => screen);
      },
    );
  }
}

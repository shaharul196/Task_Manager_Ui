import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:task_manager_app_01/ui/controller/auth_controller.dart';
import 'package:task_manager_app_01/ui/screens/main_navigation_bar_screen.dart';
import 'package:task_manager_app_01/ui/screens/sign_in_screen.dart';
import 'package:task_manager_app_01/ui/utils/asset_path.dart';
import 'package:task_manager_app_01/ui/widgets/screen_background.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  static const String name = '/splash-screen';

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {

@override
  void initState() {
    super.initState();
    _nextToMoveScreen();
  }

  Future<void> _nextToMoveScreen()async {
   await Future.delayed(Duration(seconds: 3));
   bool isLoggedIn =await AuthController.isUserLoggedIn();
   if(isLoggedIn){
     Navigator.pushReplacementNamed(context, MainNavigationBarScreen.name);
   }
   else{
     Navigator.pushNamedAndRemoveUntil(context, SignInScreen.name, (predicate) => false);

   }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ScreenBackground(
        child: Center(child: SvgPicture.asset(AssetPath.logoSvg)),
      ),
    );
  }
}

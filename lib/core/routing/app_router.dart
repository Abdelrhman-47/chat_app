import 'package:chat_app/core/routing/app_routs.dart';
import 'package:chat_app/featuers/auth/sign_up/presentation/sign_up_screen.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../../featuers/auth/log_in/presentation/log_in_screen.dart';
import '../../featuers/home/presentation/chat_screen.dart';
import '../../featuers/splash/presentation/splash_screen.dart';


class AppRouter {
  static Route<dynamic> generateRout(RouteSettings settings) {
    switch (settings.name) {
      case AppRouts.splash:
        return MaterialPageRoute(builder: (_) => SplashScreen());
        case AppRouts.logIn:
        return MaterialPageRoute(builder: (_) => LogInScreen());
        case AppRouts.signUp:
        return MaterialPageRoute(builder: (_) => SignUpScreen());case AppRouts.chatApp:
        return MaterialPageRoute(builder: (_) => ChatScreen());
      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(body: Center(child: Text('404 Not Found'))),
        );
    }
  }
}

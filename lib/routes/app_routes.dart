import 'package:chat_app/features/auth/views/login_view.dart';
import 'package:chat_app/features/auth/views/signup_view.dart';
import 'package:chat_app/features/chats/views/chat_view.dart';
import 'package:flutter/material.dart';

class Routes {
  static const String home = "/home";
  static const String login = "/login";
  static const String signup = "/signup";
  static const String chatlist = "/chatlist";

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case login:
        return MaterialPageRoute(builder: (context) => const LoginView());
      case signup:
        return MaterialPageRoute(builder: (context) => const SignupView());
      case chatlist:
        return MaterialPageRoute(builder: (context) => const ChatListView());
      default:
        return MaterialPageRoute(
          builder: (context) =>
              const Scaffold(body: Center(child: Text("Route not found"))),
        );
    }
  }
}

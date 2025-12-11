import 'package:flutter/material.dart';
import '../presentation/pages/home_page.dart';
import '../presentation/pages/chat_page.dart';

class AppRoutes {
  static const String home = '/';
  static const String chat = '/chat';
  static const String profile = '/profile';
  static const String settings = '/settings';

  static Map<String, WidgetBuilder> get routes {
    return {
      home: (context) => const HomePage(),
      chat: (context) => const ChatPage(),
      // Добавьте другие страницы здесь, когда создадите их
    };
  }
}

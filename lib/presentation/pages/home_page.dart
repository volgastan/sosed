import 'package:flutter/material.dart';
import '../../core/constants/colors.dart';
import '../../core/constants/texts.dart';
import '../widgets/buttons/primary_button.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(gradient: AppColors.primaryGradient),
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Логотип или иконка
                const Icon(Icons.handshake, size: 100, color: Colors.white),
                const SizedBox(height: 32),

                // Заголовок
                Text(
                  AppTexts.appTitle,
                  style: const TextStyle(
                    fontSize: 48,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),

                const SizedBox(height: 16),

                // Подзаголовок
                Text(
                  AppTexts.welcomeMessage,
                  style: const TextStyle(fontSize: 24, color: Colors.white70),
                  textAlign: TextAlign.center,
                ),

                const SizedBox(height: 64),

                // Кнопка перехода
                PrimaryButton(
                  text: AppTexts.chatButton,
                  onPressed: () {
                    Navigator.pushNamed(context, '/chat');
                  },
                  icon: Icons.chat,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

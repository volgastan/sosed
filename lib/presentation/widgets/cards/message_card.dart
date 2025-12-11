import 'package:flutter/material.dart';
import '../../../data/models/message.dart'; // Импортируем модель

class MessageCard extends StatelessWidget {
  final Message message;

  const MessageCard({super.key, required this.message});

  @override
  Widget build(BuildContext context) {
    // Пока вернем простой контейнер, чтобы код компилировался.
    // Позже вы его детально разработаете.
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 5.0),
      padding: const EdgeInsets.all(10.0),
      color: Colors.grey[200],
      child: Text(message.text),
    );
  }
}

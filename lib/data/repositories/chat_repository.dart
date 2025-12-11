import 'package:sosed/core/services/api_service.dart';
import '../models/message.dart';

class ChatRepository {
  final ApiService _apiService = ApiService();

  Future<List<Message>> getMessages(String chatId) async {
    try {
      final response = await _apiService.get('chats/$chatId/messages');
      final List<dynamic> messagesJson = response['messages'];

      return messagesJson
          .map(
            (json) => Message.fromJson(json, 'current_user_id'),
          ) // Заменить на реальный ID
          .toList();
    } catch (e) {
      rethrow;
    }
  }

  Future<Message> sendMessage(
    String chatId,
    String text,
    String senderId,
    String senderName,
  ) async {
    try {
      final response = await _apiService.post('chats/$chatId/messages', {
        'text': text,
        'sender_id': senderId,
        'sender_name': senderName,
      });

      return Message.fromJson(response['message'], senderId);
    } catch (e) {
      rethrow;
    }
  }
}

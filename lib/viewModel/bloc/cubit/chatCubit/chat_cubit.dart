import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../model/message/message_model.dart';

class ChatCubit extends Cubit<List<Message>> {
  ChatCubit()
      : super([
    Message(text: "Hey! How are you?", isMe: false),
    Message(text: "I'm good, thanks! You?", isMe: true),
  ]);

  void sendMessage(String text) {
    if (text.trim().isEmpty) return;

    final updatedMessages = List<Message>.from(state)
      ..add(Message(text: text, isMe: true));

    emit(updatedMessages);
  }
}

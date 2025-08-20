import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../viewModel/bloc/cubit/chatCubit/chat_cubit.dart';
import '../../../../model/message/message_model.dart';
import '../../../viewModel/bloc/cubit/app_cubit.dart';

class ChatScreen extends StatelessWidget {
  final String name;
  final String image;
  ChatScreen({super.key, required this.image, required this.name});

  final TextEditingController _controller = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final screenHeight = size.height;
    final screenWidth = size.width;
    final isSmallScreen = screenWidth < 360;
    final isDark = AppCubit.get(context).isDark;

    return BlocProvider(
      create: (_) => ChatCubit(),
      child: Builder(
        builder: (context) {
          return Scaffold(
            body: Container(
              decoration: isDark
                  ? BoxDecoration(color: Colors.black)
                  : const BoxDecoration(
                image: DecorationImage(
                  image: AssetImage('assets/images/background.png'),
                  fit: BoxFit.cover,
                ),
              ),
              child: Column(
                children: [
                  Expanded(
                    child: Scaffold(
                      backgroundColor: Colors.transparent,
                      appBar: AppBar(
                        leading: IconButton(
                          onPressed: () => Navigator.pop(context),
                          icon: Icon(Icons.arrow_back_ios,
                              color:
                              isDark ? Colors.white : const Color(0xFF1DAB61),
                              size: isSmallScreen ? 18 : 22),
                        ),
                        backgroundColor:
                        isDark ? Colors.grey[850] : Colors.white, // ✅
                        elevation: 0,
                        title: Row(
                          children: [
                            CircleAvatar(
                              radius: isSmallScreen ? 16 : 20,
                              backgroundImage: AssetImage(image),
                            ),
                            SizedBox(width: screenWidth * 0.02),
                            Flexible(
                              child: Text(
                                name,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  fontSize: isSmallScreen ? 13 : 15,
                                  fontWeight: FontWeight.bold,
                                  color: isDark ? Colors.white : Colors.black,
                                ),
                              ),
                            ),
                          ],
                        ),
                        actions: [
                          IconButton(
                            onPressed: () {},
                            icon: Icon(Icons.video_camera_back_outlined,
                                color: const Color(0xFF1DAB61),
                                size: isSmallScreen ? 20 : 24),
                          ),
                          IconButton(
                            onPressed: () {},
                            icon: Icon(Icons.call_outlined,
                                color: const Color(0xFF1DAB61),
                                size: isSmallScreen ? 20 : 24),
                          ),
                        ],
                      ),
                      body: Padding(
                        padding: EdgeInsets.all(screenWidth * 0.03),
                        child: Column(
                          children: [
                            Expanded(
                              child: BlocBuilder<ChatCubit, List<Message>>(
                                builder: (context, messages) {
                                  WidgetsBinding.instance.addPostFrameCallback((_) {
                                    if (_scrollController.hasClients) {
                                      _scrollController.jumpTo(
                                        _scrollController.position.maxScrollExtent,
                                      );
                                    }
                                  });
                                  return ListView.builder(
                                    controller: _scrollController,
                                    itemCount: messages.length,
                                    itemBuilder: (context, index) {
                                      final message = messages[index];
                                      return Align(
                                        alignment: message.isMe
                                            ? Alignment.centerRight
                                            : Alignment.centerLeft,
                                        child: Container(
                                          margin: EdgeInsets.symmetric(
                                              vertical: screenHeight * 0.005),
                                          padding: EdgeInsets.symmetric(
                                            vertical: screenHeight * 0.012,
                                            horizontal: screenWidth * 0.04,
                                          ),
                                          constraints: BoxConstraints(
                                            maxWidth: screenWidth * 0.7,
                                          ),
                                          decoration: BoxDecoration(
                                            color: message.isMe
                                                ? (isDark
                                                ? Colors.green[800]
                                                : const Color(0xFFDCF8C6))
                                                : (isDark
                                                ? Colors.grey[850]
                                                : Colors.white),
                                            borderRadius: BorderRadius.circular(12),
                                          ),
                                          child: Text(
                                            message.text,
                                            style: TextStyle(
                                              fontSize: isSmallScreen ? 13 : 15,
                                              color: isDark && !message.isMe
                                                  ? Colors.white70
                                                  : Colors.black,
                                            ),
                                          ),
                                        ),
                                      );
                                    },
                                  );
                                },
                              ),
                            ),
                            Row(
                              children: [
                                Expanded(
                                  child: TextFormField(
                                    controller: _controller,
                                    style: TextStyle(
                                        fontSize: isSmallScreen ? 13 : 15,
                                        color: isDark ? Colors.white : Colors.black),
                                    decoration: InputDecoration(
                                      hintText: 'Type a message',
                                      hintStyle: TextStyle(
                                        fontSize: isSmallScreen ? 13 : 15,
                                        color: isDark ? Colors.white54 : Colors.grey,
                                      ),
                                      contentPadding: EdgeInsets.symmetric(
                                        vertical: screenHeight * 0.012,
                                        horizontal: screenWidth * 0.04,
                                      ),
                                      border: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(20),
                                        borderSide: BorderSide.none,
                                      ),
                                      fillColor: isDark ? Colors.grey[800] : Colors.white,
                                      filled: true,
                                    ),
                                  ),
                                ),
                                SizedBox(width: screenWidth * 0.02),
                                CircleAvatar(
                                  radius: isSmallScreen ? 18 : 22,
                                  backgroundColor: const Color(0xFF1DAB61),
                                  child: IconButton(
                                    icon: Icon(Icons.send,
                                        color: Colors.white,
                                        size: isSmallScreen ? 18 : 22),
                                    onPressed: () {
                                      if (_controller.text.trim().isNotEmpty) {
                                        context
                                            .read<ChatCubit>()
                                            .sendMessage(_controller.text);
                                        _controller.clear();
                                      }
                                    },
                                  ),
                                )
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

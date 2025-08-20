import 'dart:async';
import 'package:flutter/material.dart';

class StatusViewer extends StatefulWidget {
  final String imagePath;
final String userName;
  const StatusViewer({super.key, required this.imagePath,required this.userName});

  @override
  _StatusViewerState createState() => _StatusViewerState();
}

class _StatusViewerState extends State<StatusViewer>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  Timer? _timer;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 10),
    )..forward();

    // Auto close after 10s
    _timer = Timer(const Duration(seconds: 10), () {
      if (mounted) Navigator.pop(context);
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          /// Status Image
          Center(
            child: Image.asset(
              widget.imagePath,
              fit: BoxFit.contain,
            ),
          ),

          /// Top bar: Indicator + Close button
          SafeArea(
            child: Column(
              children: [
                /// Progress bar
                AnimatedBuilder(
                  animation: _controller,
                  builder: (context, child) {
                    final color = ColorTween(
                      begin: Colors.green,
                      end: Colors.red,
                    ).evaluate(_controller);

                    return LinearProgressIndicator(
                      value: _controller.value,
                      backgroundColor: Colors.white30,
                      valueColor: AlwaysStoppedAnimation<Color>(color!),
                    );
                  },
                ),

                /// Close button aligned left
                Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.close, color: Colors.white),
                      onPressed: () => Navigator.pop(context),
                    ),
                  SizedBox(width: 10),
                    CircleAvatar(
                      radius: 20,
                      backgroundImage: AssetImage(widget.imagePath),
                    ),
                  SizedBox(width: 10),
                    Text(
                      widget.userName,
                      style: TextStyle(color: Colors.white, fontSize: 16)),
                  ],
                ),
                Spacer(),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Row(
                    children: [
                      Expanded(
                        child: TextFormField(
                          decoration: InputDecoration(
                            hintText: 'Reply',
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(20),
                              borderSide: BorderSide.none,
                            ),
                            fillColor: Colors.grey[200],
                            filled: true,
                          ),
                        ),
                      ),
                      SizedBox(width: 5,),
                      CircleAvatar(
                        backgroundColor: Colors.grey[200],
                        radius: 20,
                        child: IconButton(
                          icon: const Icon(Icons.favorite_border, color: Colors.black),
                          onPressed: () {
                            // Handle send message action
                          },
                        ),
                      ),
                    ],
                  ),
                )

              ],
            ),
          ),
        ],
      ),
    );
  }
}

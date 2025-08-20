import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:whats_app_demo/core/routes/routes.dart';
import 'package:whats_app_demo/view/screens/chat/chat_screen.dart';
import 'package:whats_app_demo/view/screens/home/home_screen.dart';
import 'package:whats_app_demo/view/screens/layout/layout_screen.dart';
import '../../view/screens/status/status_screen.dart';

class GenerateRoute {
  static Route<dynamic>? onGenerateRoute(RouteSettings settings) {
    var args = settings.arguments;
    var name = settings.name;
    if(name==ScreensRoutes.chatListScreen){
      return MaterialPageRoute(builder: (context)=>HomeScreen());
    }else if (name==ScreensRoutes.layOutScreen){
      return MaterialPageRoute(builder: (context)=>const LayoutScreen());
    }else if (name==ScreensRoutes.chatScreen){
      final args = settings.arguments as Map<String, dynamic>;
      final userName = args['name'] as String;
      final userImage = args['image'] as String;
      return MaterialPageRoute(builder: (context)=>ChatScreen(name:userName,image:userImage,));
    }else if (name==ScreensRoutes.statusScreen){
      return MaterialPageRoute(builder: (context)=>const StatusScreen());
    }
    return null;
  }
}
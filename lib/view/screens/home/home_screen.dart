import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:whats_app_demo/core/routes/routes.dart';
import 'package:whats_app_demo/view/widgets/Home/home_messages.dart';
import 'package:whats_app_demo/viewModel/bloc/cubit/app_cubit.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final h = size.height;
    final w = size.width;

    return BlocConsumer<AppCubit, AppState>(
      listener: (context, state) {},
      builder: (context, state) {
        return Scaffold(
          backgroundColor: Theme.of(context).scaffoldBackgroundColor,
          appBar: AppBar(
            backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
            elevation: 0,
            leading: IconButton(
              icon: Image.asset(
                'assets/images/ico-24-meetball.png',
                width: w * 0.07,
                color: Theme.of(context).iconTheme.color,
              ),
              onPressed: () {},
            ),
            actions: [
              IconButton(
                icon: Icon(
                  AppCubit.get(context).isDark
                      ? Icons.light_mode
                      : Icons.dark_mode,
                  color: Colors.green,
                ),
                onPressed: () {
                  AppCubit.get(context).toggleTheme();
                },
              ),
              Icon(
                Icons.camera_alt,
                color: Theme.of(context).iconTheme.color,
                size: w * 0.07,
              ),
              SizedBox(width: w * 0.05),
              Padding(
                padding: EdgeInsets.only(right: w * 0.04),
                child: CircleAvatar(
                  radius: w * 0.05,
                  backgroundColor: const Color(0xFF1DAB61),
                  child: Icon(Icons.add,
                      color: Colors.white, size: w * 0.06),
                ),
              ),
            ],
          ),
          body: Padding(
            padding: EdgeInsets.symmetric(horizontal: w * 0.02),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Chats',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: w * 0.08,
                    color: Theme.of(context).textTheme.bodyLarge?.color,
                  ),
                ),
                SizedBox(height: h * 0.02),
                TextFormField(
                  style: TextStyle(
                    color: Theme.of(context).brightness == Brightness.dark
                        ? Colors.white
                        : Colors.black,
                  ),
                  decoration: InputDecoration(
                    prefixIcon: Icon(
                      Icons.search,
                      size: w * 0.06,
                      color: Theme.of(context).brightness == Brightness.dark
                          ? Colors.white
                          : Colors.black54, // ✅ changes automatically
                    ),
                    hintText: 'Ask Meta AI or Search',
                    hintStyle: TextStyle(
                      fontSize: w * 0.04,
                      color: Theme.of(context).brightness == Brightness.dark
                          ? Colors.white70
                          : Colors.grey,
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(w * 0.05),
                      borderSide: BorderSide.none,
                    ),
                    filled: true,
                    fillColor: Theme.of(context).inputDecorationTheme.fillColor,
                  ),
                ),
                SizedBox(height: h * 0.02),
                Row(
                  children: [
                    Padding(
                      padding: EdgeInsets.only(left: w * 0.03),
                      child: Row(
                        children: [
                          Icon(Icons.unarchive_outlined,
                              color: Theme.of(context).iconTheme.color,
                              size: w * 0.06),
                          SizedBox(width: w * 0.07),
                          Text(
                            'Archived',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: w * 0.05,
                              color: Theme.of(context)
                                  .textTheme
                                  .bodyLarge
                                  ?.color,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                SizedBox(height: h * 0.02),
                Expanded(
                  child: ListView.separated(
                    itemBuilder: (context, index) {
                      return HomeMessagesWidget(
                        onTap: () {
                          Navigator.pushNamed(
                            context,
                            ScreensRoutes.chatScreen,
                            arguments: {
                              'name': chats[index].name,
                              'image': chats[index].avatarImage,
                            },
                          );
                        },
                        message: chats[index],
                      );
                    },
                    separatorBuilder: (context, index) {
                      return Padding(
                        padding: EdgeInsets.only(left: w * 0.18),
                        child: Padding(
                          padding: EdgeInsets.symmetric(vertical: h * 0.018),
                          child: Container(
                            color: Theme.of(context).dividerColor,
                            width: double.infinity,
                            height: 1,
                          ),
                        ),
                      );
                    },
                    itemCount: chats.length,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                  ),
                ),
                SizedBox(height: h * 0.01),
              ],
            ),
          ),
        );
      },
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:whats_app_demo/viewModel/bloc/cubit/app_cubit.dart';

class LayoutScreen extends StatelessWidget {
  const LayoutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Get screen size for responsiveness
    final size = MediaQuery.of(context).size;
    final isTablet = size.width > 600; // breakpoint
    final isLargePhone = size.width > 400 && size.width <= 600;

    // Scale values
    final double iconSize = isTablet ? 36 : isLargePhone ? 28 : 24;
    final double labelFontSize = isTablet ? 16 : isLargePhone ? 14 : 12;

    return BlocConsumer<AppCubit, AppState>(
      listener: (context, state) {},
      builder: (context, state) {
        return Scaffold(
          backgroundColor: Colors.white,
          body: AppCubit.get(context)
              .screens[AppCubit.get(context).currentIndex],
          bottomNavigationBar: BottomNavigationBar(
            type: BottomNavigationBarType.fixed,
            currentIndex: AppCubit.get(context).currentIndex,
            selectedFontSize: labelFontSize,
            unselectedFontSize: labelFontSize - 1,
            onTap: (index) {
              AppCubit.get(context).changeNavigationBar(index);
            },
            items: [
              BottomNavigationBarItem(
                backgroundColor: Colors.white,
                icon: Icon(
                  Icons.chat_bubble_outline,
                  color: Colors.green,
                  size: iconSize,
                ),
                label: 'Chats',
              ),
              BottomNavigationBarItem(
                icon: Icon(
                  Icons.history_toggle_off_outlined,
                  size: iconSize,
                ),
                label: 'Status',
              ),
            ],
          ),
        );
      },
    );
  }
}

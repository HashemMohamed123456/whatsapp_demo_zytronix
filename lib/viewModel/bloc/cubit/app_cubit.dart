import 'package:bloc/bloc.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:meta/meta.dart';
import 'package:whats_app_demo/view/screens/home/home_screen.dart';
import 'package:whats_app_demo/view/screens/status/status_screen.dart';

part 'app_state.dart';

class AppCubit extends Cubit<AppState> {
  AppCubit() : super(AppInitial());
  static AppCubit get(context) => BlocProvider.of<AppCubit>(context);
  List<Widget> screens=[
    HomeScreen(),
    StatusScreen(),
  ];
  int currentIndex=0;
  void changeNavigationBar(int index){
    currentIndex = index;
    emit(ChangedIndexSuccessState());
  }
  bool isDark = false;
  void toggleTheme() {
    isDark = !isDark;
    emit(AppChangeThemeState());
  }
}

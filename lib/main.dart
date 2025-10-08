import 'package:flutter/material.dart';
import 'core/utils/screen_utils.dart';
import 'features/movie_list/view/movie_list_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    ScreenUtils.init(context);
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Easy Movies',
      theme: ThemeData(
        scaffoldBackgroundColor: Colors.black,
        brightness: Brightness.dark,
      ),
      home: const MovieListScreen(),
    );
  }
}

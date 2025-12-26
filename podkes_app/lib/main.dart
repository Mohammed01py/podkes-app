import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:podkes_app/home/screen/splash_screen.dart';
import 'package:podkes_app/home/screen/home_screen.dart';
import 'package:podkes_app/home/screen/now_playing_screen.dart';
import 'package:podkes_app/home/screen/explore_screen.dart';
import 'package:podkes_app/home/screen/library_screen.dart';
import 'package:podkes_app/home/screen/profile_screen.dart';

void main() {
  SystemChrome.setSystemUIOverlayStyle(
    SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
    ),
  );
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Podkes',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.purple,
        scaffoldBackgroundColor: Color(0xFF1A1A2E),
        brightness: Brightness.dark,
      ),
      home: SplashScreen(),
      routes: {
        '/home': (context) => HomeScreen(),
        '/nowPlaying': (context) => NowPlayingScreen(),
        '/explore': (context) => ExploreScreen(),
        '/library': (context) => LibraryScreen(),
        '/profile': (context) => ProfileScreen(),
      },
    );
  }
}
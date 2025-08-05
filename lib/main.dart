import 'package:flutter/material.dart';
import 'package:flutter_habit_rpg_app/views/Sign_In_UI.dart';
import 'package:flutter_habit_rpg_app/views/sign_up_ui.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter/services.dart';


void main() {

  SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle(
    statusBarColor: Colors.white, // สีของ status bar
    statusBarIconBrightness: Brightness.dark, // ไอคอนเป็นสีเข้ม
  ));

  runApp(const HabitRPGApp());
} 

class HabitRPGApp extends StatelessWidget {
  const HabitRPGApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SignInUi(),
      theme: ThemeData(
        textTheme: GoogleFonts.notoSansTextTheme(
          Theme.of(context).textTheme,
        ),
      ),
    );
  }
}
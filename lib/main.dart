import 'package:flutter/material.dart';
import 'screens/main_shell.dart';
import 'theme/app_colors.dart';

void main() => runApp(const AquaTrackApp());

class AquaTrackApp extends StatelessWidget {
  const AquaTrackApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'AquaTrack',
      theme: ThemeData(
        scaffoldBackgroundColor: Colors.white,
        primaryColor: AppColors.primaryBlue,
        fontFamily: 'Roboto',
      ),
      home: const AquaTrackShell(),
    );
  }
}
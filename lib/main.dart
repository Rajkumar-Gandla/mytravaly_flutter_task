import 'package:flutter/material.dart';
import 'package:mytravaly_flutter_task/Screens/splash_screen.dart';

void main() {
  runApp(
    const MyTravalyFlutterTask(),
  );
}

class MyTravalyFlutterTask extends StatelessWidget {
  const MyTravalyFlutterTask({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SplashScreen(),
    );
  }
}

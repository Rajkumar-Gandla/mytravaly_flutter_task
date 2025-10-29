import 'package:flutter/material.dart';
import 'package:mytravaly_flutter_task/Screens/home_screen.dart';
import 'package:mytravaly_flutter_task/consts/appcolors.dart';

class SigninScreen extends StatefulWidget {
  const SigninScreen({super.key});

  @override
  State<SigninScreen> createState() => _SigninScreenState();
}

class _SigninScreenState extends State<SigninScreen> {
  bool _isLoading = false;

  Future<void> _mockGoogleSignIn() async {
    setState(() => _isLoading = true);

    // Simulate 3-second fake sign-in
    await Future.delayed(const Duration(seconds: 3));

    if (mounted) {
      setState(() => _isLoading = false);
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const Homescreen()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final height = size.height;
    final width = size.width;

    final isSmallScreen = height < 700;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(
              horizontal: width * 0.08,
              vertical: isSmallScreen ? 20 : 40,
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Logo
                Image.asset(
                  'assets/applogo.png',
                  height: height * 0.35,
                  width: width * 0.35,
                  fit: BoxFit.contain,
                ),

                // App Name
                Text(
                  "MyTravel",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: width * 0.10,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1,
                  ),
                ),
                SizedBox(height: height * 0.08),

                // Action Area
                AnimatedSwitcher(
                  duration: const Duration(milliseconds: 300),
                  child: _isLoading
                      ? Column(
                          key: const ValueKey("loader"),
                          children: [
                            const CircularProgressIndicator(
                              color: AppColors.primaryColor,
                              strokeWidth: 3,
                            ),
                            SizedBox(height: height * 0.025),
                            Text(
                              "Signing in...",
                              style: TextStyle(
                                color: Colors.black54,
                                fontSize: width * 0.045,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        )
                      : ElevatedButton.icon(
                          key: const ValueKey("button"),
                          onPressed: _mockGoogleSignIn,
                          icon: Image.asset(
                            'assets/google_logo.png',
                            height: width * 0.06,
                            width: width * 0.06,
                          ),
                          label: Text(
                            "Sign in with Google",
                            style: TextStyle(
                              fontSize: width * 0.045,
                              color: Colors.black,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.white,
                            elevation: 5,
                            minimumSize: Size(width * 0.8, height * 0.065),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(50),
                              side: const BorderSide(
                                color: AppColors.primaryColor,
                                width: 1.5,
                              ),
                            ),
                          ),
                        ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

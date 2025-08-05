import 'package:flutter/material.dart';
import 'package:task_provider/screens/websocket_screen.dart';


// SplashScreen shown on app launch with logo and app title
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {

   // Navigate to WebSocketPage after 3 seconds
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const WebSocketPage()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final width = size.width;
    final height = size.height;

    return Scaffold(
      body: Container(
        width: width,
        height: height,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color.fromARGB(255, 255, 255, 255), Color.fromARGB(255, 191, 233, 255)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Center(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: width * 0.1),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(
                  width: width * 0.4,
                  height: width * 0.4,
                  child: Image.asset('assets/splash_image.png'),
                ),
                SizedBox(height: height * 0.04),
                Text(
                  'WebSocket Task',
                  style: TextStyle(
                    fontSize: width * 0.06,
                    fontWeight: FontWeight.w600,
                    color: const Color.fromARGB(255, 1, 51, 93),
                    letterSpacing: 1.2,
                  ),
                ),
                SizedBox(height: height * 0.02),
                const CircularProgressIndicator(
                  valueColor: AlwaysStoppedAnimation<Color>(Color.fromARGB(255, 0, 32, 57)),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

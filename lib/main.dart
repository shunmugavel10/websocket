import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'provider/websocket_provider.dart';
import 'screens/splash_screen.dart';


// Entry point of application. In main we calling myapp widget which is entry point of UI widget of application
void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => WebSocketProvider(),
      child: const MyApp(),
    ),
  );
}

// Starting or root widget of application
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'WebSocket Echo',
      theme: ThemeData(primarySwatch: Colors.green),
      home: const SplashScreen(),
    );
  }
}

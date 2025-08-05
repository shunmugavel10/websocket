import 'package:flutter/material.dart';
import 'dart:io';


// WebSocketProvider handles the connection, sending, and receiving messages.
class WebSocketProvider with ChangeNotifier {
  WebSocket? _socket;
  final List<String> _messages = [];

  List<String> get messages => _messages;

  bool _isConnected = false;
  bool get isConnected => _isConnected;

// This future function Connecting to WebSocket server
  Future<void> connectServer() async {
    try {
      _socket = await WebSocket.connect('wss://echo.websocket.org');
      _isConnected = true;
      notifyListeners();
  // listen is used for incoming message from server
      _socket?.listen((data) {
        _messages.add('Received: $data');
        notifyListeners();
      }, onDone: () {
        _isConnected = false;
        notifyListeners();
      }, onError: (error) {
        _isConnected = false;
        notifyListeners();
      });
    } catch (_) {
      _isConnected = false;
      notifyListeners();
    }
  }

// Sends a message through the WebSocket
  void sendMessage(String message) {
    if (_socket != null && _isConnected) {
      _socket?.add(message);
      _messages.add('Sent: $message');
      notifyListeners();
    }
  }

// Clean up WebSocket connection
  @override
  void dispose() {
    _socket?.close();
    super.dispose();
  }
}

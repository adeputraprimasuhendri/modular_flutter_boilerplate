import 'dart:async';

enum WebSocketStatus { connecting, connected, disconnected, error }

abstract class WebSocketClient {
  Stream<dynamic> get messages;
  Stream<WebSocketStatus> get status;

  Future<void> connect(String url, {Map<String, dynamic>? headers});
  void send(dynamic message);
  Future<void> disconnect();
  bool get isConnected;
}

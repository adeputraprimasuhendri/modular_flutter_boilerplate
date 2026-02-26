import 'dart:async';
import 'package:logger/logger.dart';
import 'package:web_socket_channel/web_socket_channel.dart';
import 'web_socket_client.dart';

class WebSocketClientImpl implements WebSocketClient {
  final Logger _logger;
  WebSocketChannel? _channel;
  final StreamController<dynamic> _messageController =
      StreamController<dynamic>.broadcast();
  final StreamController<WebSocketStatus> _statusController =
      StreamController<WebSocketStatus>.broadcast();

  WebSocketStatus _currentStatus = WebSocketStatus.disconnected;

  WebSocketClientImpl(this._logger) {
    _statusController.add(WebSocketStatus.disconnected);
  }

  @override
  Stream<dynamic> get messages => _messageController.stream;

  @override
  Stream<WebSocketStatus> get status => _statusController.stream;

  @override
  bool get isConnected => _currentStatus == WebSocketStatus.connected;

  @override
  Future<void> connect(String url, {Map<String, dynamic>? headers}) async {
    if (isConnected) {
      _logger.i('WebSocket: Already connected to $url');
      return;
    }

    _logger.i('WebSocket: Connecting to $url');
    _setStatus(WebSocketStatus.connecting);

    try {
      _channel = WebSocketChannel.connect(
        Uri.parse(url),
        // Note: Different platforms handle headers differently in web_socket_channel.
        // For standard WebSocket, some platforms don't support headers during connect.
      );

      _channel!.stream.listen(
        (message) {
          if (_currentStatus != WebSocketStatus.connected) {
            _setStatus(WebSocketStatus.connected);
          }
          _messageController.add(message);
        },
        onDone: () {
          _logger.i('WebSocket: Connection closed by server');
          _setStatus(WebSocketStatus.disconnected);
          _channel = null;
        },
        onError: (error) {
          _logger.e('WebSocket: Connection error: $error');
          _setStatus(WebSocketStatus.error);
          _channel = null;
        },
        cancelOnError: true,
      );

      // We don't have an immediate "connected" event in web_socket_channel.
      // Usually, receiving the first message or successfully sending one confirms it.
      // But for the sake of the client, we'll assume it's "connected" once the listener is attached without error.
      _setStatus(WebSocketStatus.connected);
      _logger.i('WebSocket: Successfully connected');
    } catch (e) {
      _logger.e('WebSocket: Failed to connect: $e');
      _setStatus(WebSocketStatus.error);
      _channel = null;
    }
  }

  @override
  void send(dynamic message) {
    if (!isConnected) {
      _logger.w('WebSocket: Cannot send message, not connected');
      return;
    }
    _logger.d('WebSocket: Sending message: $message');
    _channel?.sink.add(message);
  }

  @override
  Future<void> disconnect() async {
    _logger.i('WebSocket: Disconnecting');
    await _channel?.sink.close();
    _channel = null;
    _setStatus(WebSocketStatus.disconnected);
  }

  void _setStatus(WebSocketStatus status) {
    _currentStatus = status;
    _statusController.add(status);
  }

  void dispose() {
    _messageController.close();
    _statusController.close();
    disconnect();
  }
}

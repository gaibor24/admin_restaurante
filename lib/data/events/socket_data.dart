import 'dart:convert';

import 'package:admin_app/data/api/api_constants.dart';
import 'package:web_socket_channel/web_socket_channel.dart';

import '../entities/responses/orders/orders_response.dart';

class SocketData {
  WebSocketChannel? _channel;

  Function(OrdersResponse order)? onOrderReceived;
  Function()? onConnected;
  Function()? onDisconnected;

  /// Conectar al WebSocket
  void connect() {
    final apiURL = ApiConstant.webSocket;
    final uri = Uri.parse("$apiURL/ws/kitchen/");

    _channel = WebSocketChannel.connect(uri);

    _channel!.stream.listen(
      (event) {
        try {
          final data = jsonDecode(event);

          print('socket ==> $data');

          final order = OrdersResponse.fromMap(data);

          if (onOrderReceived != null) {
            onOrderReceived!(order);
          }
        } catch (e) {
          print("WebSocket parsing error: $e");
        }
      },
      onDone: () {
        if (onDisconnected != null) onDisconnected!();
      },
      onError: (error) {
        print("WebSocket error: $error");
      },
    );

    if (onConnected != null) onConnected!();
  }

  /// Enviar datos al socket (si lo necesitas)
  void send(dynamic data) {
    if (_channel != null) {
      _channel!.sink.add(jsonEncode(data));
    }
  }

  /// Cerrar conexión
  void disconnect() {
    _channel?.sink.close();
    _channel = null;
  }
}

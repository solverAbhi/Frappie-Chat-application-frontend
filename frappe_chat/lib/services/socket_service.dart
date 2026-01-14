import 'package:web_socket_channel/web_socket_channel.dart';
import '../config/app_config.dart';

class SocketService {
  static WebSocketChannel connect() {
    return WebSocketChannel.connect(
      Uri.parse("${AppConfig.socketUrl}/socket.io/?EIO=4&transport=websocket"),
    );
  }
}

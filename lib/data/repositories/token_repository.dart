import 'package:encrypt/encrypt.dart' as encrypt;
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class TokenRepository {
  static final TokenRepository _instance = TokenRepository._internal();
  factory TokenRepository() => _instance;

  TokenRepository._internal() {
    _storage = const FlutterSecureStorage();

    _key = encrypt.Key.fromUtf8(_encryptionKey);
    _encrypter = encrypt.Encrypter(
      encrypt.AES(_key, mode: encrypt.AESMode.cbc, padding: 'PKCS7'),
    );
  }

  FlutterSecureStorage? _storage;

  // 🔐 Nuevas claves generadas (AES-256 requiere 32 bytes)
  static const String _password = 'f97486cd3f184b0fa7c22bd9f7a6e4c1';
  final String _encryptionKey = 'c1e4abf70f9d2c48a77486f2310cd8e4';

  late final encrypt.Key _key;
  late final encrypt.Encrypter _encrypter;

  // Clave única para guardar el token
  String get _token => 'token_$_password';

  // 🟩 Guardar token encriptado
  Future<void> setAccessToken(String token) async {
    try {
      final iv = encrypt.IV.fromSecureRandom(16); // IV aleatorio
      final encrypted = _encrypter.encrypt(token, iv: iv);

      // Guardamos "IV:cifrado"
      final combined = '${iv.base64}:${encrypted.base64}';

      await _storage?.write(key: _token, value: combined);
    } catch (_) {
      // No reventar la app
    }
  }

  // 🟦 Leer token y desencriptarlo
  Future<String> getAccessToken() async {
    try {
      final combined = await _storage?.read(key: _token);

      if (combined == null || combined.isEmpty || !combined.contains(':')) {
        return '';
      }

      final parts = combined.split(':');
      if (parts.length != 2) return '';

      final iv = encrypt.IV.fromBase64(parts[0]);
      final encryptedValue = parts[1];

      return _encrypter.decrypt64(encryptedValue, iv: iv);
    } catch (_) {
      return '';
    }
  }

  // 🟥 Cerrar sesión
  Future<bool> logOut() async {
    try {
      await _storage?.deleteAll();
      return true;
    } catch (_) {
      return false;
    }
  }
}

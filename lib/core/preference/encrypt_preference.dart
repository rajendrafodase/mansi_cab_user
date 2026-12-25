import 'package:encrypt_shared_preferences/provider.dart';
import 'package:encrypt/encrypt.dart';

class CustomEncryptor extends IEncryptor {
  @override
  String encrypt(String key, String plainText) {
    final keyVal = Key.fromUtf8(key.padRight(32).substring(0, 32)); // AES-256
    final encrypter = Encrypter(AES(keyVal, mode: AESMode.gcm));
    final initVector = IV.fromUtf8(key.padRight(16).substring(0, 16));
    final encrypted = encrypter.encrypt(plainText, iv: initVector);
    return encrypted.base64;
  }

  @override
  String decrypt(String key, String encryptedData) {
    final keyVal = Key.fromUtf8(key.padRight(32).substring(0, 32)); // AES-256
    final encrypter = Encrypter(AES(keyVal, mode: AESMode.gcm));
    final initVector = IV.fromUtf8(key.padRight(16).substring(0, 16));
    return encrypter.decrypt64(encryptedData, iv: initVector);
  }
}

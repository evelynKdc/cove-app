import 'dart:convert';
import 'package:cryptography/cryptography.dart'; 

class EncryptionService {
  
  final _pbkdf2 = Pbkdf2(
    macAlgorithm: Hmac.sha256(),
    iterations: 100000,
    bits: 256, 
  );
  
  final _cipher = AesGcm.with256bits();

  Future<SecretKey> _deriveKey(String password, String saltStr) async {
    final saltBytes = utf8.encode(saltStr);
    
    final secretKey = await _pbkdf2.deriveKeyFromPassword(
      password: password,
      nonce: saltBytes, 
    );
    return secretKey;
  }

  Future<String> encrypt(String plainText, String password, {String salt = 'cove-salt'}) async {
    final secretKey = await _deriveKey(password, salt);
    
    final nonce = _cipher.newNonce();
    
    final secretBox = await _cipher.encrypt(
      utf8.encode(plainText),
      secretKey: secretKey,
      nonce: nonce,
    );

    final nonceB64 = base64Encode(secretBox.nonce);
    final cipherTextB64 = base64Encode(secretBox.cipherText);
    final macB64 = base64Encode(secretBox.mac.bytes);
    
    return '$nonceB64:$cipherTextB64:$macB64';
  }

  Future<String> decrypt(String encryptedText, String password, {String salt = 'cove-salt'}) async {
    try {
      final secretKey = await _deriveKey(password, salt);
      
      final parts = encryptedText.split(':');
      if (parts.length != 3) {
        throw Exception('Formato de cifrado inválido');
      }

      final nonce = base64Decode(parts[0]);
      final cipherText = base64Decode(parts[1]);
      final macBytes = base64Decode(parts[2]);

      final secretBox = SecretBox(
        cipherText,
        nonce: nonce,
        mac: Mac(macBytes),
      );
      
      final decryptedBytes = await _cipher.decrypt(
        secretBox,
        secretKey: secretKey,
      );
      
      return utf8.decode(decryptedBytes);
    } catch (e) {
      throw Exception('Descifrado fallido. Contraseña incorrecta o datos corruptos.');
    }
  }
}
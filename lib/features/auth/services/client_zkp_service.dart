import 'dart:convert';
import 'dart:math';
import 'package:convert/convert.dart';
import 'package:boveda_app/features/auth/domain/entities/zkp_data.dart';
import 'package:cryptography/cryptography.dart';

class ClientZkpService {
  // TODO: Reemplazar 'p' y 'g'
  static final BigInt g = BigInt.from(5);
  static final BigInt p = BigInt.from(23);
  static final BigInt q = BigInt.from(22);

  Future<ZkpData> generateZkpKeys(String masterPassword) async {
    final x = await hashPasswordToSecret(masterPassword);
    final y = g.modPow(x, p); // y = g^x mod p

    return ZkpData(publicKeyY: y.toString(), p: p.toString(), g: g.toString());
  }

  Future<BigInt> hashPasswordToSecret(String masterPassword) async {
    final bytes = utf8.encode(masterPassword);

    final algorithm = Sha256();
    final hash = await algorithm.hash(bytes);

    final hashAsHex = hex.encode(
      hash.bytes,
    ); 

    return BigInt.parse(hashAsHex, radix: 16);
  }

  ({BigInt t, BigInt r}) createCommitment() {
    final r = BigInt.from(Random.secure().nextInt(1000) + 1); // r > 0
    final t = g.modPow(r, p); // t = g^r mod p
    return (t: t, r: r);
  }

  /// Genera la respuesta 's'
  /// s = (r + c*x) mod q
 Future<BigInt> createResponse({
    required BigInt r, // El secreto del compromiso
    required BigInt c, // El desafío del servidor
    required String masterPassword, 
  }) async {
    final x = await hashPasswordToSecret(masterPassword);
    
    final cx = c * x;
    
    final BigInt s = r + cx;
    
    return s;
  }

}

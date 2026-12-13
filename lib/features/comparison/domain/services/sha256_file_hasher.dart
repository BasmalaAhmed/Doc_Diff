import 'dart:io';

import 'package:crypto/crypto.dart';
import 'package:doc_diff_app/features/comparison/domain/services/file_hasher.dart';

class Sha256FileHasher implements FileHasher {
  const Sha256FileHasher();

  @override
  Future<String> sha256Of(String path) async {
    final digest = await sha256.bind(File(path).openRead()).first;
    return digest.toString();
  }
}

import 'dart:io';
import 'package:doc_diff_app/features/comparison/domain/services/sha256_file_hasher.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late Directory tempDir;

  setUp(() async {
    tempDir = await Directory.systemTemp.createTemp('docdiff_test_');
  });

  tearDown(() async {
    await tempDir.delete(recursive: true);
  });

  test('returns the known SHA-256 of "abc"', () async {
    final file = File('${tempDir.path}/a.txt')..writeAsStringSync('abc');

    final hash = await const Sha256FileHasher().sha256Of(file.path);

    expect(
      hash,
      'ba7816bf8f01cfea414140de5dae2223b00361a396177a9cb410ff61f20015ad',
    );
  });
}

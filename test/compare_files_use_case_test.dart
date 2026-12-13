import 'dart:io';

import 'package:doc_diff_app/features/comparison/domain/services/sha256_file_hasher.dart';
import 'package:doc_diff_app/features/comparison/domain/use_cases/compare_files_use_case.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late Directory tempDir;
  const useCase = CompareFilesUseCase(Sha256FileHasher());

  setUp(() async {
    tempDir = await Directory.systemTemp.createTemp('docdiff_test_');
  });

  tearDown(() async {
    await tempDir.delete(recursive: true);
  });

  File write(String name, String content) =>
      File('${tempDir.path}/$name')..writeAsStringSync(content);

  test('identical content is reported as identical', () async {
    final a = write('a.txt', 'same');
    final b = write('b.txt', 'same');

    final result = await useCase(originalPath: a.path, updatedPath: b.path);

    expect(result.isIdentical, isTrue);
  });

  test('different content is reported as different', () async {
    final a = write('a.txt', 'one');
    final b = write('b.txt', 'two');

    final result = await useCase(originalPath: a.path, updatedPath: b.path);

    expect(result.isIdentical, isFalse);
  });
}

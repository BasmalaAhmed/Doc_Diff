import 'package:doc_diff_app/features/comparison/domain/entities/comparison_result.dart';
import 'package:doc_diff_app/features/comparison/domain/services/file_hasher.dart';

class CompareFilesUseCase {
  const CompareFilesUseCase(this._hasher);

  final FileHasher _hasher;

  Future<ComparisonResult> call({
    required String originalPath,
    required String updatedPath,
  }) async {
    final hashes = await Future.wait([
      _hasher.sha256Of(originalPath),
      _hasher.sha256Of(updatedPath),
    ]);
    return ComparisonResult(originalHash: hashes[0], updatedHash: hashes[1]);
  }
}

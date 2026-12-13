import 'package:doc_diff_app/features/comparison/domain/use_cases/compare_files_use_case.dart';
import 'package:doc_diff_app/features/comparison/presentation/manager/comparison_cubit/comparison_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ComparisonCubit extends Cubit<ComparisonState> {
  ComparisonCubit(this._compareFiles) : super(const ComparisonLoading());

  final CompareFilesUseCase _compareFiles;

  Future<void> compare({
    required String originalPath,
    required String updatedPath,
  }) async {
    emit(const ComparisonLoading());
    try {
      final result = await _compareFiles(
        originalPath: originalPath,
        updatedPath: updatedPath,
      );
      if (isClosed) return;
      emit(ComparisonSuccess(result));
    } catch (_) {
      if (isClosed) return;
      emit(const ComparisonFailure('Could not read one of the files.'));
    }
  }
}
import 'package:doc_diff_app/features/comparison/presentation/manager/files_cubit/files_cubit.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('initial state has no files and cannot compare', () async {
    final cubit = FilesCubit();

    expect(cubit.state.originalFile, isNull);
    expect(cubit.state.updatedFile, isNull);
    expect(cubit.state.canCompare, isFalse);

    await cubit.close();
  });
}
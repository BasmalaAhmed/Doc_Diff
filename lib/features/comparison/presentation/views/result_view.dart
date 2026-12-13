import 'package:doc_diff_app/core/utils/app_colors.dart';
import 'package:doc_diff_app/features/comparison/domain/services/sha256_file_hasher.dart';
import 'package:doc_diff_app/features/comparison/domain/use_cases/compare_files_use_case.dart';
import 'package:doc_diff_app/features/comparison/presentation/manager/comparison_cubit/comparison_cubit.dart';
import 'package:doc_diff_app/features/comparison/presentation/manager/comparison_cubit/comparison_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ResultView extends StatelessWidget {
  const ResultView({
    super.key,
    required this.originalPath,
    required this.updatedPath,
  });

  final String originalPath, updatedPath;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => ComparisonCubit(
        const CompareFilesUseCase(Sha256FileHasher()),
      )..compare(originalPath: originalPath, updatedPath: updatedPath),
      child: Scaffold(
        backgroundColor: AppColors.background,
        appBar: AppBar(title: const Text('Comparison result')),
        body: Center(
          child: BlocBuilder<ComparisonCubit, ComparisonState>(
            builder: (context, state) => switch (state) {
              ComparisonLoading() => const CircularProgressIndicator(),
              ComparisonFailure(:final message) => Text(message),
              ComparisonSuccess(:final result) => Text(
                  result.isIdentical
                      ? 'The files are byte-for-byte identical.'
                      : 'The files are different.',
                  style: const TextStyle(fontSize: 18),
                ),
            },
          ),
        ),
      ),
    );
  }
}
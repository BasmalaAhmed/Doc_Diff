import 'package:doc_diff_app/core/utils/app_colors.dart';
import 'package:doc_diff_app/core/utils/breakpoints.dart';
import 'package:doc_diff_app/features/comparison/presentation/manager/files_cubit/files_cubit.dart';
import 'package:doc_diff_app/features/comparison/presentation/manager/files_cubit/files_state.dart';
import 'package:doc_diff_app/features/comparison/presentation/views/result_view.dart';
import 'package:doc_diff_app/features/comparison/presentation/widgets/start_comparison_section.dart';
import 'package:doc_diff_app/features/comparison/presentation/widgets/upload_cards.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeBody extends StatefulWidget {
  const HomeBody({super.key});

  @override
  State<HomeBody> createState() => _HomeBodyState();
}

class _HomeBodyState extends State<HomeBody> {
  PlatformFile? originalFile;
  PlatformFile? updatedFile;

  bool _isSameFile(PlatformFile a, int aSize, PlatformFile b) {
    final bSize = b.lengthSync();
    return a.name == b.name && bSize != null && aSize == bSize;
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  Future<void> pickPdf({required bool isOriginal}) async {
    try {
      final file = await FilePicker.pickFile(
        type: FileType.custom,
        allowedExtensions: const ['pdf'],
      );

      if (!mounted || file == null) return;

      final sizeInBytes = file.lengthSync() ?? await file.length();
      if (!mounted || sizeInBytes == null) return;

      if (sizeInBytes > 50 * 1024 * 1024) {
        _showMessage('The file size must not exceed 50 MB.');
        return;
      }

      final otherFile = isOriginal ? updatedFile : originalFile;
      if (otherFile != null && _isSameFile(file, sizeInBytes, otherFile)) {
        _showMessage('This file is already selected in the other slot.');
        return;
      }

      setState(() {
        if (isOriginal) {
          originalFile = file;
        } else {
          updatedFile = file;
        }
      });
    } catch (_) {
      if (!mounted) return;
      _showMessage('Could not open the file. Please try again.');
    }
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<FilesCubit>();
    return BlocListener<FilesCubit, FilesState>(
      listenWhen: (_, current) => current.message != null,
      listener: (context, state) {
        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(SnackBar(content: Text(state.message!)));
      },
      child: LayoutBuilder(
        builder: (context, constraints) {
          final isMobile = constraints.maxWidth < Breakpoints.tablet;
          return Padding(
            padding: EdgeInsets.symmetric(vertical: 32),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'Compare two PDFs visually',
                  style: TextStyle(
                    fontSize: isMobile ? 24 : 36,
                    color: AppColors.textPrimary,
                    fontWeight: FontWeight.w700,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 8),
                Text(
                  'Choose the original and updated versions to see the differences on every page.',
                  style: TextStyle(
                    fontSize: isMobile ? 14 : 16,
                    color: AppColors.textSecondary,
                    fontWeight: FontWeight.w400,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 38),
                BlocBuilder<FilesCubit, FilesState>(
                  builder: (context, state) {
                    return Column(
                      children: [
                        UploadCards(
                          originalFile: state.originalFile,
                          originalSize: state.originalSize,
                          updatedFile: state.updatedFile,
                          updatedSize: state.updatedSize,
                          onPickOriginal: () => cubit.pickPdf(isOriginal: true),
                          onPickUpdated: () => cubit.pickPdf(isOriginal: false),
                          onRemoveOriginal: cubit.removeOriginal,
                          onRemoveUpdated: cubit.removeUpdated,
                        ),
                        const SizedBox(height: 40),
                        StartComparisonSection(
                          canCompare: state.canCompare,
                          onStart: () {
                            Navigator.of(context).push(
                              MaterialPageRoute(
                                builder: (_) => ResultView(
                                  originalPath: state.originalFile!.path!,
                                  updatedPath: state.updatedFile!.path!,
                                ),
                              ),
                            );
                          },
                        ),
                      ],
                    );
                  },
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

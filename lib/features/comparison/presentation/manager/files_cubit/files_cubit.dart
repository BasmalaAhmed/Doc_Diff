import 'package:doc_diff_app/features/comparison/presentation/manager/files_cubit/files_state.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class FilesCubit extends Cubit<FilesState> {
  FilesCubit() : super(const FilesState());

  static const int maxFileSizeInBytes = 50 * 1024 * 1024;

  Future<void> pickPdf({required bool isOriginal}) async {
    try {
      final file = await FilePicker.pickFile(
        type: FileType.custom,
        allowedExtensions: const ['pdf'],
      );
      if (isClosed || file == null) return;

      final sizeInBytes = file.lengthSync() ?? await file.length();
      if (isClosed || sizeInBytes == null) return;

      if (sizeInBytes > maxFileSizeInBytes) {
        _emitMessage('The file size must not exceed 50 MB.');
        return;
      }

      final isDuplicate = isOriginal
          ? state.updatedFile != null &&
                _isSameFile(
                  file,
                  sizeInBytes,
                  state.updatedFile!,
                  state.updatedSize,
                )
          : state.originalFile != null &&
                _isSameFile(
                  file,
                  sizeInBytes,
                  state.originalFile!,
                  state.originalSize,
                );

      if (isDuplicate) {
        _emitMessage('This file is already selected in the other slot.');
        return;
      }

      emit(
        FilesState(
          originalFile: isOriginal ? file : state.originalFile,
          originalSize: isOriginal ? sizeInBytes : state.originalSize,
          updatedFile: isOriginal ? state.updatedFile : file,
          updatedSize: isOriginal ? state.updatedSize : sizeInBytes,
        ),
      );
    } catch (_) {
      if (isClosed) return;
      _emitMessage('Could not open the file. Please try again.');
    }
  }

  void removeOriginal() => emit(
    FilesState(updatedFile: state.updatedFile, updatedSize: state.updatedSize),
  );

  void removeUpdated() => emit(
    FilesState(
      originalFile: state.originalFile,
      originalSize: state.originalSize,
    ),
  );

  void _emitMessage(String message) {
    emit(
      FilesState(
        originalFile: state.originalFile,
        originalSize: state.originalSize,
        updatedFile: state.updatedFile,
        updatedSize: state.updatedSize,
        message: message,
      ),
    );
  }

  bool _isSameFile(PlatformFile a, int aSize, PlatformFile b, int? bSize) {
    if (a.path != null && a.path == b.path) return true;
    return a.name == b.name && aSize == bSize;
  }
}

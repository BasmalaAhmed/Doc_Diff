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

      final otherFile = isOriginal ? state.updatedFile : state.originalFile;
      if (otherFile != null && _isSameFile(file, sizeInBytes, otherFile)) {
        _emitMessage('This file is already selected in the other slot.');
        return;
      }

      emit(
        FilesState(
          originalFile: isOriginal ? file : state.originalFile,
          updatedFile: isOriginal ? state.updatedFile : file,
        ),
      );
    } catch (_) {
      if (isClosed) return;
      _emitMessage('Could not open the file. Please try again.');
    }
  }

  void removeOriginal() => emit(FilesState(updatedFile: state.updatedFile));

  void removeUpdated() => emit(FilesState(originalFile: state.originalFile));

  void _emitMessage(String message) {
    emit(
      FilesState(
        originalFile: state.originalFile,
        updatedFile: state.updatedFile,
        message: message,
      ),
    );
  }

  bool _isSameFile(PlatformFile a, int aSize, PlatformFile b) {
    final bSize = b.lengthSync();
    return a.name == b.name && bSize != null && aSize == bSize;
  }
}
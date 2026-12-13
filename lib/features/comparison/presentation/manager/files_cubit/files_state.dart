import 'package:file_picker/file_picker.dart';

class FilesState {
  const FilesState({
    this.originalFile,
    this.originalSize,
    this.updatedFile,
    this.updatedSize,
    this.message,
  });

  final PlatformFile? originalFile;
  final int? originalSize;
  final PlatformFile? updatedFile;
  final int? updatedSize;
  final String? message;

  bool get canCompare => originalFile != null && updatedFile != null;
}
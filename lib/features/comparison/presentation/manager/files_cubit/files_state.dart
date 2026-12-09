import 'package:file_picker/file_picker.dart';

class FilesState {
  const FilesState({this.originalFile, this.updatedFile, this.message});

  final PlatformFile? originalFile;
  final PlatformFile? updatedFile;
  final String? message;

  bool get canCompare => originalFile != null && updatedFile != null;
}

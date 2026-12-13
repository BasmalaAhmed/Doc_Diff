abstract interface class FileHasher {
  Future<String> sha256Of(String path);
}
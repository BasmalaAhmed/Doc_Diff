class ComparisonResult {
  const ComparisonResult({
    required this.originalHash,
    required this.updatedHash,
  });

  final String originalHash;
  final String updatedHash;

  bool get isIdentical => originalHash == updatedHash;
}
import 'package:doc_diff_app/features/comparison/domain/entities/comparison_result.dart';

sealed class ComparisonState {
  const ComparisonState();
}

class ComparisonLoading extends ComparisonState {
  const ComparisonLoading();
}

class ComparisonSuccess extends ComparisonState {
  const ComparisonSuccess(this.result);
  final ComparisonResult result;
}

class ComparisonFailure extends ComparisonState {
  const ComparisonFailure(this.message);
  final String message;
}
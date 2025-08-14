import 'package:freezed_annotation/freezed_annotation.dart';
import '../errors/failures.dart';

part 'result.freezed.dart';

@freezed
class Result<T> with _$Result<T> {
  const factory Result.success(T data) = Success<T>;
  const factory Result.failure(Failure failure) = Failed<T>;
}

extension ResultExtension<T> on Result<T> {
  bool get isSuccess => this is Success<T>;
  bool get isFailure => this is Failed<T>;
  
  T? get dataOrNull => maybeWhen(
    success: (data) => data,
    orElse: () => null,
  );
  
  Failure? get failureOrNull => maybeWhen(
    failure: (failure) => failure,
    orElse: () => null,
  );
}

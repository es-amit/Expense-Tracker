import 'package:equatable/equatable.dart';

/// High-level failures - used in BLoCs via Either pattern.
abstract class Failure extends Equatable {
  const Failure(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}

class DatabaseFailure extends Failure {
  const DatabaseFailure({String message = 'Database error occurred'})
      : super(message);
}

class RecordNotFoundFailure extends DatabaseFailure {
  const RecordNotFoundFailure({super.message = 'Record not found'});
}

class ValidationFailure extends Failure {
  const ValidationFailure({String message = 'Validation error'})
      : super(message);
}

class AiFailure extends Failure {
  const AiFailure({String message = 'AI processing failed'}) : super(message);
}

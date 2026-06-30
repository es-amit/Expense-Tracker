// Low-level exceptions — thrown only inside DataSources, never exposed to UI.

abstract class DatabaseException implements Exception {
  const DatabaseException(this.message);

  final String message;

  @override
  String toString() => '$runtimeType: $message';
}

class DatabaseInsertException extends DatabaseException {
  const DatabaseInsertException({String message = 'Failed to insert record'})
      : super(message);
}

class DatabaseUpdateException extends DatabaseException {
  const DatabaseUpdateException({String message = 'Failed to update record'})
      : super(message);
}

class DatabaseDeleteException extends DatabaseException {
  const DatabaseDeleteException({String message = 'Failed to delete record'})
      : super(message);
}

class DatabaseQueryException extends DatabaseException {
  const DatabaseQueryException({String message = 'Failed to query records'})
      : super(message);
}

class RecordNotFoundException extends DatabaseException {
  const RecordNotFoundException({String message = 'Record not found'})
      : super(message);
}

class ValidationException implements Exception {
  const ValidationException(this.message);

  final String message;

  @override
  String toString() => 'ValidationException: $message';
}

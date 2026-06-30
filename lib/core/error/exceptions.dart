// /// Low-level exceptions - used in DataSources
// class ServerException implements Exception {
//   final String message;
//   final int? statusCode;
//
//   const ServerException({
//     this.message = 'Server error occurred',
//     this.statusCode,
//   });
//
//   @override
//   String toString() => 'ServerException: $message (code: $statusCode)';
// }
//
// class CacheException implements Exception {
//   final String message;
//   const CacheException({this.message = 'Cache error occurred'});
//
//   @override
//   String toString() => 'CacheException: $message';
// }
//
// class NetworkException implements Exception {
//   final String message;
//   const NetworkException({this.message = 'Network error occurred'});
//
//   @override
//   String toString() => 'NetworkException: $message';
// }
//
// class ParseException implements Exception {
//   final String message;
//   const ParseException({this.message = 'Parse error occurred'});
//
//   @override
//   String toString() => 'ParseException: $message';
// }
//
// abstract class AuthException implements Exception {
//   const AuthException(this.message);
//
//   final String message;
//
//   @override
//   String toString() => '$runtimeType: $message';
// }
//
// class UserNotFoundException extends AuthException {
//   UserNotFoundException({String? message})
//     : super(message ?? LocaleKeys.errorsUserNotFound.tr());
// }
//
// class UserAlreadyExistsException extends AuthException {
//   UserAlreadyExistsException({String? message})
//     : super(message ?? LocaleKeys.errorsUserAlreadyExists.tr());
// }
//
// class InvalidCredentialsException extends AuthException {
//   InvalidCredentialsException({String? message})
//     : super(message ?? LocaleKeys.errorsInvalidCredentials.tr());
// }
//
// class InvalidStoredPasswordException extends AuthException {
//   InvalidStoredPasswordException({String? message})
//     : super(message ?? LocaleKeys.errorsInvalidStoredPassword.tr());
// }
//
// class SessionNotFoundException extends AuthException {
//   SessionNotFoundException({String? message})
//     : super(message ?? LocaleKeys.errorsNoSignedInSession.tr());
// }
//
// class DatabaseOperationException extends AuthException {
//   DatabaseOperationException({String? message})
//     : super(message ?? LocaleKeys.errorsDatabaseOperationFailed.tr());
// }

import 'package:expense_tracker/core/services/response/status.dart';

class ApiResponse<T> {
  Status? status;
  T? data;
  String? message;
  Exception? exception;

  ApiResponse(this.status, this.data, this.message);

  ApiResponse.loading([this.data]) : status = Status.loading;

  ApiResponse.completed(this.data, [this.message]) : status = Status.completed;

  ApiResponse.error(this.message, [this.data, this.exception])
      : status = Status.error;

  ApiResponse<T> copyWith({
    Status? updatedStatus,
    T? updatedData,
    String? updatedMessage,
  }) {
    return ApiResponse<T>(
      updatedStatus ?? status,
      updatedData ?? data,
      updatedMessage ?? message,
    );
  }

  @override
  String toString() {
    return 'Status : $status \n Message : $message \n Data: $data';
  }
}

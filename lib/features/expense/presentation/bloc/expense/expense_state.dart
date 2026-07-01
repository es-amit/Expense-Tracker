import 'package:equatable/equatable.dart';
import 'package:expense_tracker/core/services/response/api_response.dart';
import 'package:expense_tracker/features/expense/domain/entities/expense_entity.dart';
import 'package:expense_tracker/features/expense/domain/entities/scanned_receipt_entity.dart';
import 'package:image_picker/image_picker.dart';

class ExpenseState extends Equatable {
  final ApiResponse<List<ExpenseEntity>> expensesResponse;
  final ApiResponse<void>? actionResponse;
  final ApiResponse<ScannedReceiptEntity>? scannedReceipt;
  final XFile? selectedFile;

  const ExpenseState({
    required this.expensesResponse,
    this.actionResponse,
    this.scannedReceipt,
    this.selectedFile,
  });

  ExpenseState.initial()
    : expensesResponse = .completed(null),
      actionResponse = null,
      selectedFile = null,
      scannedReceipt = null;

  ExpenseState copyWith({
    ApiResponse<List<ExpenseEntity>>? expensesResponse,
    ApiResponse<void>? actionResponse,
    bool clearActionResponse = false,
    ApiResponse<ScannedReceiptEntity>? scannedReceipt,
    XFile? selectedFile,
    bool removeFile = false,
  }) {
    return ExpenseState(
      expensesResponse: expensesResponse ?? this.expensesResponse,
      scannedReceipt: removeFile ? null : scannedReceipt ?? this.scannedReceipt,
      selectedFile: removeFile ? null : selectedFile ?? this.selectedFile,
      actionResponse: clearActionResponse
          ? null
          : actionResponse ?? this.actionResponse,
    );
  }

  @override
  List<Object?> get props => [
    expensesResponse,
    actionResponse,
    scannedReceipt,
    selectedFile,
  ];
}

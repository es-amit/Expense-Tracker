import 'dart:io';

import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecase/usecase.dart';
import '../entities/scanned_receipt_entity.dart';
import '../repositories/expense_ai_repository.dart';

class ScanReceipt extends UseCase<ScannedReceiptEntity, File> {
  ScanReceipt(this._repository);

  final ExpenseAiRepository _repository;

  @override
  Future<Either<Failure, ScannedReceiptEntity>> call(File params) {
    return _repository.scanReceipt(params);
  }
}

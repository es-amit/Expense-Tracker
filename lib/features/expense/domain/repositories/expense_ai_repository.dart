import 'dart:io';

import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../entities/expense_entity.dart';
import '../entities/scanned_receipt_entity.dart';
import '../entities/spending_insight_entity.dart';

abstract class ExpenseAiRepository {
  Future<Either<Failure, ScannedReceiptEntity>> scanReceipt(File imageFile);

  Future<Either<Failure, SpendingInsightEntity>> generateInsights(
    List<ExpenseEntity> expenses,
  );
}

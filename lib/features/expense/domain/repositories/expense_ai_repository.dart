import 'dart:io';

import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../entities/scanned_receipt_entity.dart';

abstract class ExpenseAiRepository {
  Future<Either<Failure, ScannedReceiptEntity>> scanReceipt(File imageFile);
}

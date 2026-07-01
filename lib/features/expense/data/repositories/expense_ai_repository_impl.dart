import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:expense_tracker/features/expense/data/datasources/ai/expense_ai_data_source.dart';

import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/scanned_receipt_entity.dart';
import '../../domain/repositories/expense_ai_repository.dart';

class ExpenseAiRepositoryImpl implements ExpenseAiRepository {
  const ExpenseAiRepositoryImpl({required this.dataSource});

  final ExpenseAiDataSource dataSource;

  @override
  Future<Either<Failure, ScannedReceiptEntity>> scanReceipt(
    File imageFile,
  ) async {
    try {
      final result = await dataSource.scanReceipt(receiptImage: imageFile);
      return Right(result);
    } on AiException catch (e) {
      return Left(AiFailure(message: e.message));
    } on FormatException catch (e) {
      return Left(
        AiFailure(message: 'Could not parse AI response: ${e.message}'),
      );
    } catch (e) {
      return Left(AiFailure(message: e.toString()));
    }
  }
}

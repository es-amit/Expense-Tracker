import 'package:expense_tracker/core/services/ai/ai_client.dart';
import 'package:expense_tracker/core/services/ai/gemini_ai_client.dart';
import 'package:expense_tracker/features/expense/data/datasources/ai/expense_ai_data_source.dart';
import 'package:get_it/get_it.dart';

import 'core/constants/app_config.dart';
import 'core/database/app_database.dart';
import 'features/expense/data/datasources/local/expense_local_data_source.dart';
import 'features/expense/data/repositories/expense_ai_repository_impl.dart';
import 'features/expense/data/repositories/expense_repository_impl.dart';
import 'features/expense/domain/repositories/expense_ai_repository.dart';
import 'features/expense/domain/repositories/expense_repository.dart';
import 'features/expense/domain/usecases/add_expense.dart';
import 'features/expense/domain/usecases/delete_expense.dart';
import 'features/expense/domain/usecases/generate_spending_insights.dart';
import 'features/expense/domain/usecases/get_all_expenses.dart';
import 'features/expense/domain/usecases/get_spending_analytics.dart';
import 'features/expense/domain/usecases/scan_receipt.dart';
import 'features/expense/domain/usecases/update_expense.dart';
import 'features/expense/presentation/bloc/analytics/analytics_bloc.dart';
import 'features/expense/presentation/bloc/expense/expense_bloc.dart';

final GetIt sl = GetIt.instance;

Future<void> initDependencies() async {
  //==============================
  // CORE
  //==============================
  sl.registerLazySingleton<AppDatabase>(() => AppDatabase.instance);
  sl.registerLazySingleton<AiClient>(
    () => GeminiAiClient(apiKey: AppConfig.geminiApiKey),
  );

  //==============================
  // FEATURES
  //==============================
  await _initExpenseFeature();
}

Future<void> _initExpenseFeature() async {
  // DataSource
  sl.registerLazySingleton<ExpenseLocalDataSource>(
    () => ExpenseLocalDataSourceImpl(database: sl()),
  );
  sl.registerLazySingleton<ExpenseAiDataSource>(
    () => ExpenseAiDataSourceImpl(sl()),
  );

  // Repository
  sl.registerLazySingleton<ExpenseRepository>(
    () => ExpenseRepositoryImpl(dataSource: sl()),
  );
  sl.registerLazySingleton<ExpenseAiRepository>(
    () => ExpenseAiRepositoryImpl(dataSource: sl()),
  );

  // UseCases
  sl.registerLazySingleton<GetAllExpenses>(() => GetAllExpenses(sl()));
  sl.registerLazySingleton<AddExpense>(() => AddExpense(sl()));
  sl.registerLazySingleton<UpdateExpense>(() => UpdateExpense(sl()));
  sl.registerLazySingleton<DeleteExpense>(() => DeleteExpense(sl()));
  sl.registerLazySingleton<ScanReceipt>(() => ScanReceipt(sl()));
  sl.registerLazySingleton<GetSpendingAnalytics>(
    () => GetSpendingAnalytics(sl()),
  );
  sl.registerLazySingleton<GenerateSpendingInsights>(
    () => GenerateSpendingInsights(sl()),
  );

  // Bloc — LazySingleton so the form route shares state with the shell tabs.
  sl.registerLazySingleton<ExpenseBloc>(
    () => ExpenseBloc(
      getAllExpenses: sl(),
      addExpense: sl(),
      updateExpense: sl(),
      deleteExpense: sl(),
      scanReceipt: sl(),
    ),
  );
  sl.registerLazySingleton<AnalyticsBloc>(
    () => AnalyticsBloc(
      getSpendingAnalytics: sl(),
      generateSpendingInsights: sl(),
    ),
  );
}

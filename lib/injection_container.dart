import 'package:get_it/get_it.dart';

import 'core/database/app_database.dart';
import 'features/expense/data/datasources/expense_local_data_source.dart';
import 'features/expense/data/repositories/expense_repository_impl.dart';
import 'features/expense/domain/repositories/expense_repository.dart';
import 'features/expense/domain/usecases/add_expense.dart';
import 'features/expense/domain/usecases/delete_expense.dart';
import 'features/expense/domain/usecases/get_all_expenses.dart';
import 'features/expense/domain/usecases/update_expense.dart';
import 'features/expense/presentation/bloc/expense_bloc.dart';

final GetIt sl = GetIt.instance;

Future<void> initDependencies() async {
  //==============================
  // CORE
  //==============================
  sl.registerLazySingleton<AppDatabase>(() => AppDatabase.instance);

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

  // Repository
  sl.registerLazySingleton<ExpenseRepository>(
    () => ExpenseRepositoryImpl(dataSource: sl()),
  );

  // UseCases
  sl.registerLazySingleton<GetAllExpenses>(() => GetAllExpenses(sl()));
  sl.registerLazySingleton<AddExpense>(() => AddExpense(sl()));
  sl.registerLazySingleton<UpdateExpense>(() => UpdateExpense(sl()));
  sl.registerLazySingleton<DeleteExpense>(() => DeleteExpense(sl()));

  // Bloc — LazySingleton so the form route shares state with the shell tabs.
  sl.registerLazySingleton<ExpenseBloc>(
    () => ExpenseBloc(
      getAllExpenses: sl(),
      addExpense: sl(),
      updateExpense: sl(),
      deleteExpense: sl(),
    ),
  );
}

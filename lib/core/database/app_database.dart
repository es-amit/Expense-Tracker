import 'package:path/path.dart' as p;
import 'package:sqflite/sqflite.dart';

class AppDatabase {
  AppDatabase._internal();

  static final AppDatabase instance = AppDatabase._internal();

  static const String _databaseName = 'expense_tracker.db';
  static const int _databaseVersion = 1;
  static const String expensesTable = 'expenses';

  Database? _database;

  Future<Database> get database async {
    if (_database != null) {
      return _database!;
    }

    _database = await _openDatabase();
    return _database!;
  }

  Future<Database> _openDatabase() async {
    final String databasesPath = await getDatabasesPath();
    final String path = p.join(databasesPath, _databaseName);

    return openDatabase(
      path,
      version: _databaseVersion,
      onConfigure: (Database db) async {
        await db.execute('PRAGMA foreign_keys = ON');
      },
      onCreate: _onCreate,
      onUpgrade: _onUpgrade,
    );
  }

  Future<void> _onCreate(Database db, int version) async {
    await _createExpensesTable(db);
  }

  Future<void> _onUpgrade(Database db, int oldVersion, int newVersion) async {
    if (oldVersion < 2) {
      await _createExpensesTable(db);
    }
  }

  Future<void> _createExpensesTable(Database db) async {
    await db.execute('''
      CREATE TABLE $expensesTable (
        id TEXT PRIMARY KEY,
        merchant_name TEXT NOT NULL,
        amount REAL NOT NULL CHECK (amount >= 0),
        category TEXT NOT NULL 
          CHECK (
            category IN (
              'food',
              'shopping',
              'travel',
              'utilities',
              'entertainment',
              'others'
            )
          ),
        receipt_image TEXT,
        transaction_date TEXT NOT NULL,
        note TEXT,
        created_at TEXT NOT NULL,
        updated_at TEXT NOT NULL,
      )
    ''');

    await db.execute('''
      CREATE INDEX idx_expenses_date
      ON $expensesTable(transaction_date)
    ''');

    await db.execute('''
      CREATE INDEX idx_expenses_category
      ON $expensesTable(category)
    ''');
  }
}

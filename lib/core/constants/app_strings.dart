class AppStrings {
  AppStrings._();

  static const appName = 'Expense Tracker';
  static const somethingWentWrong = 'Something went wrong!';

  // Expense list
  static const expenses = 'Expenses';
  static const totalSpent = 'Total Spent';
  static const noExpensesYet = 'No expenses yet';
  static const noExpensesSubtitle = 'Tap + to add your first expense';

  // Expense form
  static const addExpense = 'Add Expense';
  static const editExpense = 'Edit Expense';
  static const merchantName = 'Merchant Name';
  static const merchantHint = 'e.g. Starbucks';
  static const amount = 'Amount';
  static const amountHint = '0.00';
  static const category = 'Category';
  static const date = 'Date';
  static const note = 'Note (optional)';
  static const noteHint = 'Add a note...';
  static const save = 'Save';
  static const cancel = 'Cancel';
  static const delete = 'Delete';
  static const edit = 'Edit';

  // Categories
  static const food = 'Food';
  static const shopping = 'Shopping';
  static const travel = 'Travel';
  static const utilities = 'Utilities';
  static const entertainment = 'Entertainment';
  static const others = 'Others';

  // Validation
  static const merchantRequired = 'Merchant name is required';
  static const amountRequired = 'Amount is required';
  static const amountInvalid = 'Please enter a valid amount';
  static const amountMustBePositive = 'Amount must be greater than zero';
  static const categoryRequired = 'Please select a category';

  // Errors
  static const loadExpensesError = 'Failed to load expenses';
  static const addExpenseError = 'Failed to add expense';
  static const updateExpenseError = 'Failed to update expense';
  static const deleteExpenseError = 'Failed to delete expense';

  // Success
  static const expenseAdded = 'Expense added successfully';
  static const expenseUpdated = 'Expense updated successfully';
  static const expenseDeleted = 'Expense deleted';

  // Delete dialog
  static const deleteExpenseTitle = 'Delete Expense';
  static const deleteExpenseMessage =
      'Are you sure you want to delete this expense?';
  static const confirm = 'Confirm';
}

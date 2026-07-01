class AppStrings {
  AppStrings._();

  static const appName = 'Expense Tracker';
  static const somethingWentWrong = 'Something went wrong!';

  // Navigation
  static const home = 'Home';
  static const history = 'History';
  static const analytics = 'Analytics';

  // Expense list
  static const expenses = 'Expenses';
  static const totalSpent = 'Total Spent';
  static const noExpensesYet = 'No expenses yet';
  static const noExpensesSubtitle = 'Tap + to add your first expense';
  static const noMoreExpenses = 'No more expenses';
  static const retry = 'Retry';

  // Expense history
  static const expenseHistory = 'Expense History';
  static const noHistory = 'No expense history';

  // Analytics
  static const expenseAnalytics = 'Analytics';
  static const byCategory = 'Spending by Category';
  static const monthlySpending = 'Monthly Spending';
  static const noAnalyticsData = 'Add some expenses to see analytics';
  static const transactions = 'transactions';
  static const transaction = 'transaction';
  static const today = 'Today';
  static const thisWeek = 'This Week';
  static const thisMonth = 'This Month';
  static const thisYear = 'This Year';
  static const custom = 'Custom';
  static const selectDateRange = 'Select Date Range';
  static const totalSpending = 'Total Spending';
  static const vsLastPeriod = 'vs last period';
  static const noTransactionsInRange = 'No transactions in this period';
  static const aiInsights = 'AI Insights';
  static const generateInsights = 'Generate Insights';
  static const regenerate = 'Regenerate';
  static const generatingInsights = 'Generating insights…';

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
  static const analyticsError = 'Failed to load analytics';

  // Success
  static const expenseAdded = 'Expense added successfully';
  static const expenseUpdated = 'Expense updated successfully';
  static const expenseDeleted = 'Expense deleted';

  // Delete dialog
  static const deleteExpenseTitle = 'Delete Expense';
  static const deleteExpenseMessage =
      'Are you sure you want to delete this expense?';
  static const confirm = 'Confirm';

  // Receipt Scanner
  static const scanReceipt = 'Scan Receipt';
  static const scanReceiptSubtitle = 'Capture or pick a receipt image';
  static const camera = 'Camera';
  static const gallery = 'Gallery';
  static const chooseImageSource = 'Choose Image Source';
  static const scanningReceipt = 'Scanning receipt…';
  static const receiptScanned = 'Receipt scanned successfully';
  static const scanFailed = 'Could not extract data from receipt';
  static const reviewExtractedData = 'Review Extracted Data';
  static const reviewSubtitle = 'Edit any field before saving';
  static const confirmAndFill = 'Confirm & Fill Form';
  static const rescan = 'Rescan';
  static const noImageSelected = 'No image selected';
  static const tapToSelectImage = 'Tap to select a receipt image';
  static const receiptImage = 'Receipt Image';
  static const extractedData = 'Extracted Data';
  static const scanReceiptError = 'Failed to scan receipt';
  static const extractData = 'Extract Data';
}

enum ExpenseCategory {
  food,
  shopping,
  travel,
  utilities,
  entertainment,
  others,
}

extension ExpenseCategoryExtension on ExpenseCategory {
  String get displayName {
    switch (this) {
      case ExpenseCategory.food:
        return 'Food';
      case ExpenseCategory.shopping:
        return 'Shopping';
      case ExpenseCategory.travel:
        return 'Travel';
      case ExpenseCategory.utilities:
        return 'Utilities';
      case ExpenseCategory.entertainment:
        return 'Entertainment';
      case ExpenseCategory.others:
        return 'Others';
    }
  }

  String get value {
    switch (this) {
      case ExpenseCategory.food:
        return 'food';
      case ExpenseCategory.shopping:
        return 'shopping';
      case ExpenseCategory.travel:
        return 'travel';
      case ExpenseCategory.utilities:
        return 'utilities';
      case ExpenseCategory.entertainment:
        return 'entertainment';
      case ExpenseCategory.others:
        return 'others';
    }
  }

  static ExpenseCategory fromValue(String value) {
    return ExpenseCategory.values.firstWhere(
      (c) => c.value == value,
      orElse: () => ExpenseCategory.others,
    );
  }
}

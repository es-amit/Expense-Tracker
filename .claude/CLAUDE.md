# CLAUDE.md

## Project Overview

This project is a Flutter application developed using **Clean Architecture**, **BLoC**, and **Functional Programming** principles.

The goal is to build production-quality, maintainable, scalable, and testable code.

Every decision should prioritize:

- Readability
- Scalability
- Reusability
- Testability
- Separation of Concerns

Never sacrifice architecture for convenience.

---

# Tech Stack

- Flutter
- flutter_bloc
- Equatable
- Dartz (Either)
- GetIt (Dependency Injection)
- Hive / Isar (Local Database)
- Google ML Kit (OCR)
- Dio (Networking if required)
- Freezed (optional)
- Injectable (optional)

---

# Architecture

The project follows Feature First + Clean Architecture.

```
lib/
│
├── core/
│   ├── constants/
│   ├── theme/
│   ├── network/
│   ├── services/
│   ├── widgets/
│   ├── utils/
│   ├── errors/
│   ├── extensions/
│   │
│   ├── app_colors.dart
│   ├── app_strings.dart
│   ├── app_assets.dart
│   ├── app_dimensions.dart
│   ├── app_text_styles.dart
│   └── app_routes.dart
│
├── features/
│
│   ├── expense/
│   │
│   ├── data/
│   │   ├── datasource/
│   │   ├── models/
│   │   └── repositories/
│   │
│   ├── domain/
│   │   ├── entities/
│   │   ├── repositories/
│   │   └── usecases/
│   │
│   └── presentation/
│       ├── bloc/
│       ├── pages/
│       └── widgets/
│
├── di/
│
└── main.dart
```

Never break Clean Architecture boundaries.

---

# Layer Responsibilities

## Presentation

Contains only:

- Screens
- Widgets
- Bloc
- Navigation

Presentation layer must NEVER:

- Call APIs
- Access database
- Perform business logic

---

## Domain

Contains:

- Entities
- Repository Contracts
- UseCases

The Domain layer must never depend on Flutter.

---

## Data

Contains:

- Models
- Repository Implementations
- Local Database
- OCR
- Remote Services

---

# State Management

Use **flutter_bloc** only.

Flow:

UI

↓

Bloc

↓

UseCase

↓

Repository

↓

Datasource

Never bypass this flow.

---

# Functional Programming

Use immutable programming whenever possible.

Always prefer:

- final
- const
- copyWith()
- Either<Failure, Success>
- fold()

Avoid mutable state.

Never throw exceptions from UseCases.

Return Failure instead.

---

# Dependency Injection

All dependencies must be registered inside GetIt.

Never instantiate classes inside widgets.

❌ Wrong

```
ExpenseRepository()
```

✅ Correct

Inject through constructor.

---

# Repository Pattern

Every feature must expose an abstract repository.

Example

```
abstract class ExpenseRepository
```

Implementation belongs inside Data layer.

Presentation must never access Models.

Only Entities.

---

# UseCases

Each UseCase performs exactly ONE action.

Good examples:

- AddExpense
- UpdateExpense
- DeleteExpense
- GetExpenses
- ScanReceipt
- GenerateInsights

Never create God UseCases.

---

# Bloc Guidelines

Every feature has its own Bloc.

Bloc responsibilities:

- Handle events
- Call UseCases
- Emit states

Bloc must never:

- Parse JSON
- Access database
- Call APIs directly

Always use Equatable.

---

# UI Guidelines

Keep widgets small.

Maximum:

≈150 lines

Extract reusable widgets aggressively.

---

# Widget Naming

Every reusable widget file starts with:

```
widget_
```

Examples

```
widget_expense_card.dart
widget_category_chip.dart
widget_loading.dart
```

Class names start with:

```
WidgetExpenseCard
WidgetCategoryChip
WidgetLoading
```

---

# Screen Naming

```
expense_page.dart

receipt_scanner_page.dart

insights_page.dart
```

Never call screens

```
screen.dart

home.dart

new.dart
```

Use descriptive names.

---

# Naming Convention

## Variables

```
expenseList

selectedCategory

currentExpense

receiptImage
```

---

## Functions

```
getExpenses()

saveExpense()

deleteExpense()

scanReceipt()

generateInsights()
```

---

## Boolean

Always start with

```
is

has

can

should
```

Example

```
isLoading

hasPermission

canDelete

shouldRefresh
```

---

# Strings

Never hardcode strings.

Every text belongs inside

```
core/app_strings.dart
```

Example

```
AppStrings.save

AppStrings.cancel

AppStrings.expenses

AppStrings.totalSpent
```

No exceptions.

---

# Colors

Never use

```
Colors.blue

Colors.red

Color(...)
```

Every color belongs inside

```
core/app_colors.dart
```

Example

```
AppColors.primary

AppColors.error

AppColors.success

AppColors.background
```

---

# Assets

Never write

```
assets/images/logo.png
```

Instead

```
AppAssets.logo
```

---

# Text Styles

Never create inline TextStyle.

Use

```
AppTextStyles
```

Example

```
AppTextStyles.heading

AppTextStyles.body

AppTextStyles.caption
```

---

# Dimensions

Never hardcode

```
SizedBox(height: 18)
```

Use

```
AppDimensions.spacing16

AppDimensions.radius12

AppDimensions.padding20
```

---

# Local Database

UI should never know which database is used.

Hive/Isar should remain inside Data layer.

Repository abstracts storage implementation.

---

# OCR

Receipt scanning should be isolated.

Create a service.

Example

```
ReceiptOcrService
```

UI → Bloc → UseCase → Repository → OCR Service

---

# Error Handling

Do not use try/catch inside UI.

Errors flow:

Datasource

↓

Repository

↓

Failure

↓

UseCase

↓

Bloc

↓

UI

UI only displays the error.

---

# Reusable Components

Extract whenever a component can be reused.

Examples

- Buttons
- Text Fields
- Empty State
- Loading Indicator
- Expense Card
- Category Chip
- Receipt Image
- Dialogs

---

# Extensions

Prefer extensions over utility methods.

Example

```
DateTimeExtension

StringExtension

BuildContextExtension

DoubleExtension
```

---

# Code Style

Always use:

- const constructors
- trailing commas
- meaningful variable names
- descriptive method names

Avoid:

- nested if statements
- long methods
- duplicated logic

---

# Performance

Prefer

```
const

ListView.builder

BlocSelector

Value Objects
```

Avoid rebuilding the entire screen.

---

# Documentation

Every public class should have a short documentation comment.

Complex business logic should include comments explaining *why*, not *what*.

---

# Testing

Architecture should support:

- Unit Tests
- Bloc Tests
- Repository Tests

Business logic must be independent of Flutter.

---

# Before Writing Code

Always ask:

Can this widget be reused?

Can this logic become a UseCase?

Can this method be extracted?

Can this state be simplified?

Can this component become generic?

If the answer is yes, refactor first.

---

# Things Never Allowed

❌ Hardcoded strings

❌ Hardcoded colors

❌ Inline TextStyles

❌ Business logic inside UI

❌ API calls inside Bloc

❌ Database access inside UI

❌ Models inside Presentation

❌ Huge widgets

❌ Huge methods

❌ Duplicate code

❌ Magic numbers

❌ Unnecessary comments

---

# Always Follow

✅ Clean Architecture

✅ Feature-first structure

✅ SOLID Principles

✅ Repository Pattern

✅ Functional Programming

✅ BLoC Pattern

✅ Immutable State

✅ Reusable Widgets

✅ Dependency Injection

✅ Production-quality code

✅ Maintainable code

✅ Readable code

✅ Testable architecture

When implementing any feature, prioritize architecture and code quality over speed. Every feature should be easy to extend, easy to test, and easy to maintain.
import 'package:financio/repository/expenserepository.dart';
import 'package:flutter/cupertino.dart';
import 'package:financio/model/expensemodel.dart';

class ExpenseProvider extends ChangeNotifier {
  final ExpenseRepository _repository = ExpenseRepository();

  bool isLoading = false;
  List<Expense> _expenses = [];
  List<Expense> get expenses => _expenses;
  String? errorMessage;

  // Action Methods
  Future<void> addExpense(Expense expense) async {
    try {
      await _repository.addExpense(expense);
      _expenses.add(expense);
    } catch (e) {
      errorMessage = e.toString();
    }
    notifyListeners();
  }

  Future<void> fetchExpense() async {
    isLoading = true;
    notifyListeners();

    _expenses = await _repository.fetchExpense();

    isLoading = false;
    notifyListeners();
  }

  Future<void> deleteExpense(Expense expense) async {
    try {
      await _repository.deleteExpense(expense.id);
      _expenses.removeWhere((e) => e.id == expense.id);
    } catch (e) {
      errorMessage = e.toString();
    }
    notifyListeners();
  }

  Future<void> updateExpense(Expense expense) async {
    try {
      await _repository.updateExpense(expense);
      int index = _expenses.indexWhere((e) => e.id == expense.id);
      if (index != -1) {
        _expenses[index] = expense;
      }
    } catch (e) {
      errorMessage = e.toString();
    }
    notifyListeners();
  }

  // Computed Properties

  //total expense
  double get totalExpense {
    double total = 0;
    for (var expense in _expenses) {
      if (expense.isExpense) {
        total += expense.amount;
      }
    }
    return total;
  }
  //total income
  double get totalIncome {
    double total = 0;
    for (var expense in _expenses) {
      if (!expense.isExpense) {
        total += expense.amount;
      }
    }
    return total;
  }
  // total balance
  double get totalBalance {
    return totalIncome - totalExpense;
  }
  // transaction list
  List<Expense> get transactionList {
    return _expenses.reversed.toList();

  }

  // Pie chart data
  Map<String, double> get categoryWiseExpense {
    Map<String, double> result = {};

    for (var transaction in _expenses) {
      if (transaction.isExpense) {
        if (result.containsKey(transaction.category)) {
          result[transaction.category] =
              result[transaction.category]! + transaction.amount;
        } else {
          result[transaction.category] = transaction.amount;
        }
      }
    }

    return result;
  }
}


import 'package:splitter_app/controller/storage.dart';

class ExpenseController {
  static List getExpenses() {
    return StorageService.expensesBox.values.toList();
  }

  static void addExpense(String title, double amount, String paidBy) {
    StorageService.expensesBox.add({
      "title": title,
      "amount": amount,
      "paidBy": paidBy,
    });
  }

  static void deleteExpense(int index) {
    StorageService.expensesBox.deleteAt(index);
  }
}

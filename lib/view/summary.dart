import 'package:flutter/material.dart';
import 'package:splitter_app/controller/expense.dart';

class SummaryScreen extends StatelessWidget {
  const SummaryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final expenses = ExpenseController.getExpenses();
    double total = expenses.fold(0, (sum, e) => sum + (e["amount"] as double));

    return Scaffold(
      appBar: AppBar(title: Center(child: const Text("Summary"))),
      body: Center(
        child: Text("Total Trip Expense: ₹$total",
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
      ),
    );
  }
}

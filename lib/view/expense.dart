import 'package:flutter/material.dart';
import 'package:splitter_app/controller/expense.dart';

class ExpenseScreen extends StatefulWidget {
  const ExpenseScreen({super.key});

  @override
  State<ExpenseScreen> createState() => _ExpenseScreenState();
}

class _ExpenseScreenState extends State<ExpenseScreen> {
  final titleCtrl = TextEditingController();
  final amountCtrl = TextEditingController();
  final paidByCtrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final expenses = ExpenseController.getExpenses();

    return Scaffold(
      appBar: AppBar(title: Center(child: const Text("Expenses"))),
      body: ListView.builder(
        itemCount: expenses.length,
        itemBuilder: (context, i) {
          final e = expenses[i];
          return ListTile(
            title: Text(e["title"]),
            subtitle: Text("₹${e["amount"]} paid by ${e["paidBy"]}"),
            trailing: IconButton(
              icon: const Icon(Icons.delete),
              onPressed: () {
                ExpenseController.deleteExpense(i);
                setState(() {});
              },
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showDialog(
            context: context,
            builder: (_) => AlertDialog(
              title: const Text("Add Expense"),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextField(controller: titleCtrl, decoration: const InputDecoration(labelText: "Title")),
                  TextField(controller: amountCtrl, decoration: const InputDecoration(labelText: "Amount"), keyboardType: TextInputType.number),
                  TextField(controller: paidByCtrl, decoration: const InputDecoration(labelText: "Paid By")),
                ],
              ),
              actions: [
                TextButton(
                  onPressed: () {
                    ExpenseController.addExpense(
                      titleCtrl.text,
                      double.tryParse(amountCtrl.text) ?? 0,
                      paidByCtrl.text,
                    );
                    titleCtrl.clear();
                    amountCtrl.clear();
                    paidByCtrl.clear();
                    setState(() {});
                    Navigator.pop(context);
                  },
                  child: const Text("Save"),
                )
              ],
            ),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}

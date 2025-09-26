import 'package:flutter/material.dart';
import 'package:splitter_app/view/expense.dart';
import 'package:splitter_app/view/summary.dart';
import 'package:splitter_app/view/trip.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _index = 0;

  final screens = const [
    TripScreen(),
    ExpenseScreen(),
    SummaryScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: screens[_index],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: (i) => setState(() => _index = i),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.card_travel), label: "Trips"),
          NavigationDestination(icon: Icon(Icons.money), label: "Expenses"),
          NavigationDestination(icon: Icon(Icons.balance), label: "Summary"),
        ],
      ),
    );
  }
}

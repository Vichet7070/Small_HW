
import 'package:flutter/material.dart';

import '../models/expense.dart';
import 'expense_card.dart';

class ExpensesScreen extends StatefulWidget {
  const ExpensesScreen({super.key});

  @override
  State<ExpensesScreen> createState() => _ExpensesScreenState();
}

class _ExpensesScreenState extends State<ExpensesScreen> {
  final List<Expense> _allExpenses = [
    Expense(
      title: 'Flutter Course',
      amount: 19.99,
      date: DateTime(2026, 6, 14),
      category: ExpenseType.work,
    ),
    Expense(
      title: 'Cinema',
      amount: 15.69,
      date: DateTime(2026, 6, 14),
      category: ExpenseType.leisure,
    ),
    Expense(
      title: 'Salad',
      amount: 15.69,
      date: DateTime(2026, 6, 14),
      category: ExpenseType.food,
    ),
    Expense(
      title: 'Guitar',
      amount: 22.69,
      date: DateTime(2026, 6, 14),
      category: ExpenseType.leisure,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Expenses'),
      ),
      body: _allExpenses.isEmpty
          ? const Center(
              child: Text('No expenses yet.'),
            )
          : ListView.builder(
              itemCount: _allExpenses.length,
              itemBuilder: (context, index) {
                return ExpenseCard(
                  expense: _allExpenses[index],
                );
              },
            ),
    );
  }
}

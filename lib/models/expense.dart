import 'package:uuid/uuid.dart';
const _uuid = Uuid();
enum ExpenseType {
  food, 
  travel,
  leisure, 
  work
  }

class Expense{
  final String id;
  final String title;
  final double amount;
  final DateTime date;
  final ExpenseType category;

  Expense({
    required this.title, 
    required this.amount, 
    required this.date, 
    required this.category
    }): id = _uuid.v4();

}
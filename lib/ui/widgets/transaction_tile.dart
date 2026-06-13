import 'package:financio/provider/expenceprovider.dart';
import 'package:financio/ui/screens/transaction_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../model/expensemodel.dart';

class TransactionTile extends StatelessWidget {
  final Expense transaction;
  const TransactionTile({super.key, required this.transaction});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      tileColor: Colors.grey[200],
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
      ),
      leading: transaction.isExpense
          ? Icon(Icons.arrow_downward, color: Colors.red, size: 32)
          : Icon(Icons.arrow_upward, color: Colors.green, size: 32),
      title: Text(
        transaction.title,
        style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
      ),
      subtitle: Text(
        "${transaction.category} • ${transaction.date.day}/${transaction.date.month}/${transaction.date.year}",
      ),
      trailing: Text(
        "${transaction.isExpense ? '-' : '+'} ₹${transaction.amount}",
        style: TextStyle(
          color: transaction.isExpense ? Colors.red : Colors.green,
          fontSize: 20,
        ),
      ),
    );
  }
}

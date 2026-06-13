import 'package:financio/provider/expenceprovider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../widgets/transaction_tile.dart';

class TransactionScreen extends StatelessWidget {
  const TransactionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final transactions = context.watch<ExpenseProvider>().transactionList;
    return Scaffold(
      appBar: AppBar(
        title: Text('All Transactions', style: TextStyle(color: Colors.white)),
        centerTitle: true,
        backgroundColor: Colors.indigo[800],
      ),
      body: transactions.isEmpty
          ? Center(
              child: Text(
                'No transaction here',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
            )
          : ListView.builder(
              padding: EdgeInsetsGeometry.all(12),
              itemCount: transactions.length,
              itemBuilder: (context, index) {
                final transaction = transactions[index];
                return Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: TransactionTile(transaction: transaction),
                );
              },
            ),
    );
  }
}

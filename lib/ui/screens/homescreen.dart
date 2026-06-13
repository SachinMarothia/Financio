import 'package:financio/ui/screens/report_screen.dart';
import 'package:financio/ui/screens/transaction_screen.dart';
import 'package:financio/ui/widgets/QuickActionCard.dart';
import 'package:financio/ui/widgets/balanceCard.dart';
import 'package:financio/ui/widgets/transaction_tile.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:financio/provider/expenceprovider.dart';
import 'addexpense.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final transactions = context.watch<ExpenseProvider>().transactionList;
    return Scaffold(
      backgroundColor: Colors.grey[200],
      // appBar: AppBar(
      //   title: Text(
      //     'Financio',
      //     style: TextStyle(color: Colors.white, fontWeight: FontWeight.w800),
      //   ),
      //   centerTitle: true,
      //   backgroundColor: Colors.brown,
      // ),
      body: SafeArea(
        top: true,
        bottom: true,
        left: true,
        right: true,
        child: Padding(
          padding: EdgeInsets.all(8),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 8),
                Text(
                  'Good Morning 👋',
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 8),
                BalanceCard(),
                SizedBox(height: 12),
                Text(
                  'Quick Action >',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: Colors.grey[900],
                  ),
                ),
                SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    QuickActionCard(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => AddExpense()),
                        );
                      },
                      action_icon: Icons.wallet,
                      text: 'Add Income',
                      color: Colors.purple,
                    ),
                    QuickActionCard(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => AddExpense()),
                        );
                      },
                      action_icon: Icons.download_for_offline,
                      text: 'Add Expense',
                      color: Colors.blueAccent,
                    ),
                    QuickActionCard(
                      onTap: () {},
                      action_icon: Icons.pie_chart,
                      text: 'Budget',
                      color: Colors.blueGrey,
                    ),
                    QuickActionCard(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => ReportScreen(),
                          ),
                        );
                      },
                      action_icon: Icons.sticky_note_2,
                      text: 'Report',
                      color: Colors.deepOrange,
                    ),
                  ],
                ),
                SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Recent Transactions',
                      style: TextStyle(
                        color: Colors.black87,
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    TextButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => TransactionScreen(),
                          ),
                        );
                      },
                      child: Text(
                        'See All',
                        style: TextStyle(
                          color: Colors.indigo[900],
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 12),
                Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: transactions.isEmpty
                      ? Center(
                          child: Container(
                            height: 250,
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  Icons.receipt_long_outlined,
                                  size: 50,
                                  color: Colors.grey,
                                ),
                                SizedBox(height: 10),
                                Text(
                                  'No Recent Transactions',
                                  style: TextStyle(
                                    fontSize: 22,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                SizedBox(height: 8),
                                Text(
                                  'Start by adding your first expense',
                                  style: TextStyle(
                                    fontSize: 18,
                                    color: Colors.grey[800],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        )
                      : ListView.builder(
                          padding: EdgeInsetsGeometry.all(12),
                          shrinkWrap: true,
                          physics: NeverScrollableScrollPhysics(),
                          itemCount: transactions.length > 5
                              ? 5
                              : transactions.length,
                          itemBuilder: (context, index) {
                            final transaction = transactions[index];
                            return Padding(
                              padding: const EdgeInsets.only(bottom: 8),
                              child: TransactionTile(transaction: transaction),
                            );
                          },
                        ),
                ),
                // PieChart(PieChartData())
                // Quic action
                // Recent Transection
                // Bottom Nav
              ],
            ),
          ),
        ),
      ),
      //floatingActionButtonLocation: FloatingActionButtonLocation.miniCenterDocked,
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.indigo[500],
        foregroundColor: Colors.white,
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => AddExpense()),
          );
        },
        child: Icon(Icons.add, size: 32),
      ),
    );
  }
}

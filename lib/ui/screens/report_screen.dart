import 'package:financio/provider/expenceprovider.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ReportScreen extends StatefulWidget {
  const ReportScreen({super.key});

  @override
  State<ReportScreen> createState() => _ReportScreenState();
}

class _ReportScreenState extends State<ReportScreen> {
  @override
  Widget build(BuildContext context) {
    final categoryData = context.watch<ExpenseProvider>().categoryWiseExpense;

    List<PieChartSectionData> sections = [
      PieChartSectionData(
        value: categoryData["Food & Dining"] ?? 0,
        //title: "Food",
        color: Colors.green,
        radius: 90,
        titleStyle: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
      ),
      PieChartSectionData(
        value: categoryData["Shopping"] ?? 0,
        //title: "Shopping",
        color: Colors.blueAccent,
        radius: 90,
        titleStyle: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
      ),
      PieChartSectionData(
        value: categoryData["Transport"] ?? 0,
        //title: "Transport",
        color: Colors.red,
        radius: 90,
        titleStyle: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
      ),
      PieChartSectionData(
        value: categoryData["Bills & Utilities"] ?? 0,
        //title: "Bills",
        color: Colors.orange,
        radius: 90,
        titleStyle: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
      ),
      PieChartSectionData(
        value: categoryData["Entertainment"] ?? 0,
        //title: "Entertainment",
        color: Colors.purple,
        radius: 90,
        titleStyle: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
      ),
      PieChartSectionData(
        value: categoryData["Other"] ?? 0,
        //title: "Other",
        color: Colors.grey,
        radius: 90,
        titleStyle: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
      ),
    ];

    return Scaffold(
      backgroundColor: Colors.grey[200],
      appBar: AppBar(backgroundColor: Colors.grey[200]),
      body: SafeArea(
        top: true,
        bottom: true,
        left: true,
        right: true,
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text(
                  "Expense Analysis",
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 6),
                Text(
                  'See where your money is being spent',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
                ),
                SizedBox(height: 10),
                Container(
                  padding: EdgeInsetsGeometry.only(
                    top: 10,
                    bottom: 10,
                    left: 20,
                    right: 20,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.cyan[800],
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "Total Income",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 20,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          Text(
                            '₹ ${context.watch<ExpenseProvider>().totalIncome}',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 20,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 8),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "Total Expense",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 20,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          Text(
                            '₹ ${context.watch<ExpenseProvider>().totalExpense}',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 20,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 8),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "Total Balance",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 20,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          Text(
                            '₹ ${context.watch<ExpenseProvider>().totalBalance}',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 20,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 14),
                SizedBox(
                  height: 300,
                  child: categoryData.isEmpty
                      ? Center(
                          child: Container(
                            decoration: BoxDecoration(),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  Icons.dataset_linked_sharp,
                                  color: Colors.blue[800],
                                  size: 80,
                                ),
                                SizedBox(height: 12),
                                Text(
                                  'There is no any transaction to show Pie Chart',
                                  style: TextStyle(
                                    color: Colors.grey[800],
                                    fontWeight: FontWeight.bold,
                                    fontSize: 18,
                                  ),
                                ),
                                SizedBox(height: 12),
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
                      : PieChart(
                          PieChartData(
                            sections: sections,
                            sectionsSpace: 2,
                            startDegreeOffset: 90,
                            centerSpaceRadius: 60,
                          ),
                        ),
                ),
                SizedBox(height: 12),
                Text(
                  'Category Breakdown',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 20,
                    color: Colors.deepPurple[700],
                  ),
                ),
                SizedBox(height: 12),
                ListTile(
                  leading: Icon(Icons.circle, color: Colors.orange, size: 24),
                  title: Text(
                    'Bills and Utilities',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800),
                  ),
                  trailing: Text(
                    "₹ ${(categoryData["Bills & Utilities"] ?? 0).toString()}",
                    style: TextStyle(
                      color: Colors.grey[700],
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                ListTile(
                  leading: Icon(Icons.circle, color: Colors.green, size: 24),
                  title: Text(
                    'Food & Dining',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800),
                  ),
                  trailing: Text(
                    "₹ ${(categoryData["Food & Dining"] ?? 0).toString()}",
                    style: TextStyle(
                      color: Colors.grey[700],
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                ListTile(
                  leading: Icon(
                    Icons.circle,
                    color: Colors.blueAccent,
                    size: 24,
                  ),
                  title: Text(
                    'Shopping',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800),
                  ),
                  trailing: Text(
                    "₹ ${(categoryData["Shopping"] ?? 0).toString()}",
                    style: TextStyle(
                      color: Colors.grey[700],
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                ListTile(
                  leading: Icon(Icons.circle, color: Colors.red, size: 24),
                  title: Text(
                    'Transport',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800),
                  ),
                  trailing: Text(
                    "₹ ${(categoryData["Transport"] ?? 0).toString()}",
                    style: TextStyle(
                      color: Colors.grey[700],
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                ListTile(
                  leading: Icon(Icons.circle, color: Colors.purple, size: 24),
                  title: Text(
                    'Entertainment',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800),
                  ),
                  trailing: Text(
                    "₹ ${(categoryData["Entertainment"] ?? 0).toString()}",
                    style: TextStyle(
                      color: Colors.grey[700],
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                ListTile(
                  leading: Icon(Icons.circle, color: Colors.grey, size: 24),
                  title: Text(
                    'Other',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800),
                  ),
                  trailing: Text(
                    "₹ ${(categoryData["Other"] ?? 0).toString()}",
                    style: TextStyle(
                      color: Colors.grey[700],
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

//title: "Food\n₹${(categoryData["Food & Dining"] ?? 0).toInt()}"

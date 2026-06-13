import 'package:financio/ui/screens/homescreen.dart';
import 'package:financio/ui/screens/profile_screen.dart';
import 'package:financio/ui/screens/transaction_screen.dart';
import 'package:flutter/material.dart';

import 'budget_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int index = 0;
  List<Widget> screens = [
    HomeScreen(),
    TransactionScreen(),
    BudgetScreen(),
    ProfileScreen(),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: screens[index],
        bottomNavigationBar: BottomNavigationBar(
          showUnselectedLabels: true,
          iconSize: 28,
          selectedItemColor: Colors.indigo[900],
          backgroundColor: Colors.pink,
          unselectedItemColor: Colors.grey[800],
          currentIndex: index,
          onTap: (value) {
            setState(() {
              index = value;
            });
          },
          items: [
            BottomNavigationBarItem(label: 'Home', icon: Icon(Icons.home)),
            BottomNavigationBarItem(
              icon: Icon(Icons.table_chart),
              label: 'Transaction',
            ),
            BottomNavigationBarItem(icon: Icon(Icons.money), label: 'Budget'),
            BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
          ],
        )
    );
  }
}

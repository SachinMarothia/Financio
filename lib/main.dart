import 'package:financio/provider/expenceprovider.dart';
import 'package:financio/ui/screens/addexpense.dart';
import 'package:financio/ui/screens/homescreen.dart';
import 'package:financio/ui/screens/main_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';


void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
        create: (_) => ExpenseProvider(),
      child: MaterialApp(
        // routes: {
        //   '/' : (context) => HomeScreen(),
        //   '/addexpense' : (context) => AddExpense()
        // },
        home: MainScreen(),
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}

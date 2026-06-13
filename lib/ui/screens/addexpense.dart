import 'package:financio/model/expensemodel.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../provider/expenceprovider.dart';

class AddExpense extends StatefulWidget {
  const AddExpense({super.key});

  @override
  State<AddExpense> createState() => _AddExpenseState();
}

class _AddExpenseState extends State<AddExpense> {
  TextEditingController title = TextEditingController();
  TextEditingController note = TextEditingController();
  TextEditingController amount = TextEditingController();
  final GlobalKey<FormState> globalKey = GlobalKey<FormState>();
  String? selectedCategory;
  DateTime? selectedDate;
  bool isExpense = true;
  final List<String> expenseCategory = [
    "Food & Dining",
    "Shopping",
    "Transport",
    "Bills & Utilities",
    "Entertainment",
    "Other",
  ];
  final List<String> incomeCategories = [
    "Salary",
    "Business",
    "Freelancing",
    "Investment",
    "Gift",
    "Other",
  ];
  @override
  Widget build(BuildContext context) {
    final categories = isExpense ? expenseCategory : incomeCategories;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.grey[400],
      ),
      backgroundColor: Colors.grey[300],
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(8),
          child: Column(
            children: [
              SizedBox(height: 16),
              SingleChildScrollView(
                child: Container(
                  padding: EdgeInsets.all(10),
                  margin: EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(color: Colors.blueGrey),
                    boxShadow: [BoxShadow(color: Colors.black87)],
                  ),
                  child: Form(
                    key: globalKey,
                    child: Column(
                      spacing: 6,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        SizedBox(height: 12),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            ChoiceChip(
                              label: Text('Expense'),
                              selected: isExpense,
                              selectedColor: Colors.red[200],
                              onSelected: (value) {
                                setState(() {
                                  isExpense = true;
                                  selectedCategory = null;
                                });
                              },
                            ),
                            SizedBox(width:40),
                            ChoiceChip(
                              label: Text('Income'),
                              selected: !isExpense,
                              selectedColor: Colors.green[200],
                              onSelected: (value) {
                                setState(() {
                                  isExpense = false;
                                  selectedCategory = null;
                                });
                              },
                            )
                          ],
                        ),
                        SizedBox(height: 12),
                        TextFormField(
                          controller: title,
                          decoration: InputDecoration(
                            prefixIcon: Icon(Icons.note),
                            label: Text('Add Title'),
                            border: OutlineInputBorder(),
                          ),
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Title can not be empty';
                            }
                          },
                        ),
                        SizedBox(height: 12),
                        TextFormField(
                          controller: note,
                          decoration: InputDecoration(
                            prefixIcon: Icon(Icons.note),
                            label: Text('Note'),
                            border: OutlineInputBorder(),
                          ),
                        ),
                        SizedBox(height: 16),
                        TextFormField(
                          controller: amount,
                          keyboardType: TextInputType.number,
                          decoration: InputDecoration(
                            prefixIcon: Icon(Icons.currency_rupee),
                            label: Text('Add Amount'),
                            border: OutlineInputBorder(),
                          ),
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Amount can not be empty';
                            }
                          },
                        ),
                        SizedBox(height: 16),
                        DropdownButtonFormField<String>(
                          decoration: InputDecoration(
                            labelText: 'Select Category',
                            border: OutlineInputBorder(),
                          ),
                          initialValue: selectedCategory,
                          items: categories
                                  .map(
                                    (e) => DropdownMenuItem(
                                      value: e,
                                      child: Text(e),
                                    ),
                                  )
                                  .toList(),
                          onChanged: (value) {
                            setState(() {
                              selectedCategory = value;
                            });
                          },
                          validator: (value) {
                            if (value == null) {
                              return 'Please select an option';
                            }
                            return null;
                          },
                        ),
                        SizedBox(height: 18),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            Text(
                              'Select Date',
                              style: TextStyle(
                                fontSize: 22,
                                color: Colors.indigo[900],
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            GestureDetector(
                              onTap: () async {
                                final pickedDate = await showDatePicker(
                                  context: context,
                                  initialDate: DateTime.now(),
                                  firstDate: DateTime(1980),
                                  lastDate: DateTime(2100),
                                );
                                if (pickedDate != null) {
                                  setState(() {
                                    selectedDate = pickedDate;
                                  });
                                }
                              },
                              child: Container(
                                padding: EdgeInsets.symmetric(
                                  vertical: 16,
                                  horizontal: 10,
                                ),
                                decoration: BoxDecoration(
                                  border: Border.all(color: Colors.grey),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Text(
                                  selectedDate == null
                                      ? "Date"
                                      : "${selectedDate!.day}/${selectedDate!.month}/${selectedDate!.year}",
                                ),
                              ),
                            ),
                          ],
                        ),

                        SizedBox(height: 16),
                        ElevatedButton(
                          onPressed: () async {
                            if (globalKey.currentState!.validate()) {
                              Expense expense = Expense(
                                id: DateTime.now().millisecondsSinceEpoch
                                    .toString(),
                                title: title.text,
                                amount: double.parse(amount.text),
                                category: selectedCategory!,
                                date: selectedDate!,
                                isExpense: isExpense,
                                note: note.text,
                              );

                              await context.read<ExpenseProvider>().addExpense(
                                expense,
                              );
                              Navigator.pop(context);
                            }
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.blue[800],
                            foregroundColor: Colors.white,
                          ),
                          child: Text(
                            isExpense ? 'Add Expense' : 'Add Income',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        SizedBox(height: 12),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import '../services/transaction_service.dart';

class DashboardScreen extends StatelessWidget {
  final TransactionService service;

  DashboardScreen({required this.service});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            Card(
              color: Colors.blue[50],
              child: ListTile(
                title: Text("Balance"),
                trailing: Text("\$${service.balance.toStringAsFixed(2)}",
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              ),
            ),
            SizedBox(height: 10),
            Card(
              child: ListTile(
                title: Text("Income"),
                trailing: Text("\$${service.totalIncome.toStringAsFixed(2)}",
                    style: TextStyle(color: Colors.green)),
              ),
            ),
            Card(
              child: ListTile(
                title: Text("Expenses"),
                trailing: Text("\$${service.totalExpenses.toStringAsFixed(2)}",
                    style: TextStyle(color: Colors.red)),
              ),
            ),
            SizedBox(height: 20),
            // Placeholder for chart
            Container(
              height: 200,
              color: Colors.grey[200],
              child: Center(child: Text("Spending Chart Here")),
            )
          ],
        ),
      ),
    );
  }
}
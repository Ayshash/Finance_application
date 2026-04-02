import 'package:flutter/material.dart';
import '../services/transaction_service.dart';
import '../widgets/transaction_card.dart';
import '../models/transaction.dart';
import 'add_transaction_screen.dart';

class TransactionsScreen extends StatefulWidget {
  final TransactionService service;

  TransactionsScreen({required this.service});

  @override
  _TransactionsScreenState createState() => _TransactionsScreenState();
}

class _TransactionsScreenState extends State<TransactionsScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Transactions")),
      body: widget.service.transactions.isEmpty
          ? Center(child: Text("No transactions yet"))
          : ListView.builder(
              itemCount: widget.service.transactions.length,
              itemBuilder: (context, index) {
                final tx = widget.service.transactions[index];
                return TransactionCard(
                  transaction: tx,
                  onDelete: () {
                    setState(() {
                      widget.service.removeTransaction(tx.id);
                    });
                  },
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        child: Icon(Icons.add),
        onPressed: () async {
          final result = await Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (_) => AddTransactionScreen(service: widget.service)));
          setState(() {});
        },
      ),
    );
  }
}
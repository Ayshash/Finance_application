import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';
import '../services/transaction_service.dart';
import '../models/transaction.dart';

class AddTransactionScreen extends StatefulWidget {
  final TransactionService service;

  AddTransactionScreen({required this.service});

  @override
  _AddTransactionScreenState createState() => _AddTransactionScreenState();
}

class _AddTransactionScreenState extends State<AddTransactionScreen> {
  final _formKey = GlobalKey<FormState>();
  String _title = '';
  double _amount = 0;
  String _type = 'expense';
  String _category = 'General';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Add Transaction")),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                decoration: InputDecoration(labelText: "Title"),
                onSaved: (value) => _title = value ?? '',
                validator: (value) =>
                    value == null || value.isEmpty ? 'Enter title' : null,
              ),
              TextFormField(
                decoration: InputDecoration(labelText: "Amount"),
                keyboardType: TextInputType.number,
                onSaved: (value) => _amount = double.tryParse(value ?? '0') ?? 0,
                validator: (value) =>
                    value == null || value.isEmpty ? 'Enter amount' : null,
              ),
              DropdownButtonFormField(
                value: _type,
                items: ['income', 'expense']
                    .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                    .toList(),
                onChanged: (value) => _type = value.toString(),
                decoration: InputDecoration(labelText: "Type"),
              ),
              TextFormField(
                decoration: InputDecoration(labelText: "Category"),
                onSaved: (value) => _category = value ?? 'General',
              ),
              SizedBox(height: 20),
              ElevatedButton(
                child: Text("Add"),
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    _formKey.currentState!.save();
                    final tx = Transaction(
                      id: Uuid().v4(),
                      title: _title,
                      amount: _amount,
                      type: _type,
                      category: _category,
                      date: DateTime.now(),
                    );
                    widget.service.addTransaction(tx);
                    Navigator.pop(context);
                  }
                },
              )
            ],
          ),
        ),
      ),
    );
  }
}
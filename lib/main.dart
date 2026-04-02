import 'package:flutter/material.dart';
import 'services/transaction_service.dart';
import 'screens/dashboard_screen.dart';
import 'screens/transactions_screen.dart';
//note:it is the first time i build an windows app
//i use ai tools to build te app wiht my knowledge of flutter and dart programming language
void main() {
  runApp(FinanceApp());
}

class FinanceApp extends StatefulWidget {
  const FinanceApp({Key? key}) : super(key: key);

  @override
  State<FinanceApp> createState() => _FinanceAppState();
}

class _FinanceAppState extends State<FinanceApp> {
  final TransactionService service = TransactionService();

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Finance Companion',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: HomeScreen(service: service),
    );
  }
}

class HomeScreen extends StatefulWidget {
  final TransactionService service;
  HomeScreen({required this.service});

  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  late final List<Widget> _screens;

  @override
  void initState() {
    super.initState();
    _screens = [
      DashboardScreen(service: widget.service),
      TransactionsScreen(service: widget.service),
    ];
  }

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.dashboard), label: "Dashboard"),
          BottomNavigationBarItem(icon: Icon(Icons.list), label: "Transactions"),
        ],
      ),
    );
  }
}
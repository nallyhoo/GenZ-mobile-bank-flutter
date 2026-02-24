import 'package:flutter/material.dart';

class SpendingAnalyticsScreen extends StatelessWidget {
  const SpendingAnalyticsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Spending Analytics'),
      ),
      body: const Center(
        child: Text('Spending Analytics Screen'),
      ),
    );
  }
}

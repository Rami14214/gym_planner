import 'package:flutter/material.dart';

class GoalPage extends StatefulWidget {
  const GoalPage({super.key, required this.days});

  final int days;

  @override
  State<GoalPage> createState() => _GoalPageState();
}

class _GoalPageState extends State<GoalPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Goal Page'),
      ),
      body: Center(
        child: Text('Selected days: ${widget.days}'),
      )
    );
  }
}
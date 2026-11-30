import 'package:flutter/material.dart';
import '../models/plan_data.dart';

class GoalPage extends StatefulWidget {
  const GoalPage({super.key, required this.days});

  final int days;

  @override
  State<GoalPage> createState() => _GoalPageState();
}

class _GoalPageState extends State<GoalPage> {

  String _goal = 'Build Muscle';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Goal Page'),
      ),
     body: ListView(
  padding: EdgeInsets.all(16.0),
  children: [
    Text('What is your training goal?'),
    RadioGroup<String>(
      groupValue: _goal,                
      onChanged: (value) {               
        setState(() {
          _goal = value!;
        });
      },
      child: Column(
        children: repsByGoal.keys.map((goal) {   
          return RadioListTile<String>(
            value: goal,
            title: Text(goal),
            subtitle: Text(repsByGoal[goal]!),
          );
          }).toList(),
            ),
          ),
        ],
      ),
    );
  }
}
import 'package:flutter/material.dart';
import '../models/training_plan.dart';
import 'weekly_plan_page.dart';

class ExtrasPage extends StatefulWidget {
  const ExtrasPage({super.key, required this.days, required this.goal});

  final int days;
  final String goal;

  @override
  State<ExtrasPage> createState() => _ExtrasPageState();
}

class _ExtrasPageState extends State<ExtrasPage> {
  Set<String> _extras = {};                               
  List<String> _extraOptions = ['Warm-up', 'Core work', 'Stretching'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Session extras'),
      ),
      body: ListView(
        padding: EdgeInsets.all(16.0),
        children: [
          Text('Add to each session (optional):'),
          Column(
            children: _extraOptions.map((extra) {
              return CheckboxListTile(
                title: Text(extra),
                value: _extras.contains(extra),   
                onChanged: (value) {
                  setState(() {
                    if (value == true) {
                      _extras.add(extra);
                    } else {
                      _extras.remove(extra);
                    }
                  });
                },
              );
            }).toList(),
          ),
          const SizedBox(height: 24.0),
          ElevatedButton(
            child: Text('Show my plan'),
            onPressed: () {
              try {
                TrainingPlan plan = TrainingPlan(days: widget.days, goal: widget.goal, extras: _extras);
                Navigator.of(context).push(
                MaterialPageRoute(
                builder: (context) => const WeeklyPlanPage(),
                settings: RouteSettings(arguments: plan),
                ),
);
              } catch (e) {
                print(e);
              }
            },
          ),
        ],
      ),
    );
  }
}
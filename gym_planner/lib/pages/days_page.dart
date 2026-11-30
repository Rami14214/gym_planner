import 'package:flutter/material.dart';
import 'goal_page.dart';

class DaysPage extends StatefulWidget {
  const DaysPage({super.key});

  @override
  State<DaysPage> createState() => _DaysPageState();
}

class _DaysPageState extends State<DaysPage> {

  int _days = 4;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Training Split Planner')
      ),
      body: ListView(
        padding: EdgeInsets.all(16.0),
        children:[
          Text('Select your training days per week:'),
          DropdownButton<int>(
            value: _days,
            isExpanded: true,
            items: [2, 3, 4, 5, 6].map((int value) {
              return DropdownMenuItem<int>(
                value: value,
                child: Text('$value days'),
              );
            }).toList(),
            onChanged:(value) {
              setState(() {
                _days = value!;
              });
            }
          ),
          const SizedBox(height: 24.0),
          ElevatedButton(child: Text('Next'), onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => GoalPage(days: _days)),
            );
          })
        ]
      )
    );
  }
}
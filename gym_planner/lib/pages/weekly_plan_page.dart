import 'package:flutter/material.dart';
import '../models/training_plan.dart';
import 'session_guide_page.dart';


class WeeklyPlanPage extends StatelessWidget {
  const WeeklyPlanPage({super.key});

  @override
  Widget build(BuildContext context) {
    final plan = ModalRoute.of(context)!.settings.arguments as TrainingPlan;

    return Scaffold(
      appBar: AppBar(
        title: Text('Your weekly plan'),
      ),
      body: ListView(
        padding: EdgeInsets.all(16.0),
        children: [
          Text(
            plan.splitName(),
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8.0),
          Text(plan.reps(), style: TextStyle(fontSize: 16)),
          const SizedBox(height: 16.0),

          Column(
            children: plan.sessions().map((s) {
              return Column(
                children: [
                  Text(
                    '${s.day} - ${s.title}',             
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  Text(s.muscles.join(', ')), 
                  const SizedBox(height: 8.0),
                  ElevatedButton(
                    child: Text('View session'),
                    onPressed: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (context) => SessionGuidePage(
                            session: s,
                            reps: plan.reps(),
                            extras: plan.extras,
                          ),
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 24.0),
                ],
              );
            }).toList(),
          ),

          Text(
            plan.extras.isEmpty
                ? 'No extras added'
                : 'Added to each session: ${plan.extras.join(', ')}',
          ),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import '../models/session.dart';
import '../models/plan_data.dart';

// Stateful, because the selected muscle changes when the user
// picks another one from the drop-down.
class SessionGuidePage extends StatefulWidget {
  const SessionGuidePage({
    super.key,
    required this.session,
    required this.reps,
    required this.extras,
  });

  final Session session;
  final String reps; 
  final Set<String> extras;

  @override
  State<SessionGuidePage> createState() => _SessionGuidePageState();
}

class _SessionGuidePageState extends State<SessionGuidePage> {
  String _muscle = '';   // the muscle currently shown

  @override
  void initState() {  //the opposite of dispose in week 7
    super.initState();
    _muscle = widget.session.muscles[0];
  }

  @override
  Widget build(BuildContext context) {
    List<String> otherMuscles = [];
    for (String m in widget.session.muscles) {
      if (m != _muscle) {
        otherMuscles.add(m);
      }
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.session.title),
      ),
      body: ListView(
        padding: EdgeInsets.all(16.0),
        children: [
          Text('Choose a muscle'),
          DropdownButton<String>(
            value: _muscle,
            isExpanded: true,
            items: widget.session.muscles.map((m) {
              return DropdownMenuItem<String>(
                value: m,
                child: Text(m),
              );
            }).toList(),
            onChanged: (value) {
              setState(() {
                _muscle = value!;
              });
            },
          ),
          const SizedBox(height: 16.0),
          Text(
            _muscle,
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8.0),
          Text(muscleDescriptions[_muscle]!),
          const SizedBox(height: 8.0),
          Text('Example exercise: ${exampleExercises[_muscle]!}'),
          const SizedBox(height: 8.0),
          Text(
            widget.reps,
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 24.0),
          Text('Also trained in ${widget.session.title}:'),
          Text(otherMuscles.join(', ')),
          const SizedBox(height: 16.0),

          Text(
            widget.extras.isEmpty
                ? 'No extras added'
                : '${widget.extras.join(' and ')} included',
          ),
        ],
      ),
    );
  }
}

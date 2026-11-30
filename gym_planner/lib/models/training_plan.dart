import 'session.dart';
import 'plan_data.dart';

class TrainingPlan {
  int _days = 0; 
  String _goal = '';
  Set<String> _extras = {};

  TrainingPlan({required int days, required String goal, Set<String>? extras}) {

    if (days < 2 || days > 6) {
      throw Exception('Days must be between 2 and 6');
    }

    if (extras != null) {
      _extras = extras;
    }

    if (!repsByGoal.containsKey(goal)) {
      throw Exception('Invalid goal: $goal');
    }

    _days = days;
    _goal = goal;
    
  }

  String splitName() {
    return splitNames[_days]!;
  }

  String reps() {
    return repsByGoal[_goal]!;
  }

  Set<String> get extras => _extras;

  List<Session> sessions() {
    List<String> titles = sessionTitles[_days]!;
    List<String> days = weekdays[_days]!;
    List<Session> sessions = [];
    for (int i = 0; i < titles.length; i++) {
      sessions.add(Session(title: titles[i], day: days[i], muscles: muscleGroups[titles[i]]!));

    }
    return sessions;
  }

  @override
  String toString() {
    return 'TrainingPlan{splitName: ${splitName()},reps: ${reps()}, days: $_days, goal: $_goal, extras: $_extras}';
  }

}
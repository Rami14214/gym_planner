import 'session.dart';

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

    _days = days;
    _goal = goal;
    
  }



}
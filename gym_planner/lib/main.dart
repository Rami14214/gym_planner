import 'models/training_plan.dart';

void main() {
  try {
    TrainingPlan p1 = TrainingPlan(days: 4, goal: 'Build muscle', extras: {'Warm-up'});
    print('Plan created');
    TrainingPlan p2 = TrainingPlan(days: 9, goal: 'Build muscle', extras: {});
    print('This should not print');
  } catch (e) {
    print(e);
  }
}
Map<String, String> repsByGoal = {
  'Build muscle': '3-4 sets of 8-12 reps',
  'Get stronger': '4-5 sets of 4-6 reps',
  'Stay fit': '3-4 sets of 12-15 reps',
};

Map<int, String> splitNames = {
  2: 'Full Body',
  3: 'Full Body',
  4: 'Upper/Lower',
  5: 'Push/Pull/Legs + Upper/Lower',
  6: 'Push/Pull/Legs ',
};


Map<int, List<String>> weekdays = {
  2: ['Monday', 'Thursday'],
  3: ['Monday', 'Wednesday', 'Friday'],
  4: ['Monday', 'Tuesday', 'Thursday', 'Friday'],
  5: ['Monday', 'Tuesday', 'Wednesday', 'Friday', 'Saturday'],
  6: ['Monday', 'Tuesday', 'Wednesday', 'Thursday', 'Friday', 'Saturday'],
};


Map<int, List<String>> sessionTitles = {
  2: ['Full Body A', 'Full Body B'],
  3: ['Full Body A', 'Full Body B', 'Full Body A'],
  4: ['Upper A', 'Lower A', 'Upper B', 'Lower B'],
  5: ['Push A', 'Pull A', 'Legs A', 'Upper A', 'Lower A'],
  6: ['Push A', 'Pull A', 'Legs A', 'Push B', 'Pull B', 'Legs B'],
};


List<String> upperMuscles = ['Chest', 'Back', 'Shoulders', 'Biceps', 'Triceps'];
List<String> lowerMuscles = ['Quadriceps', 'Hamstrings', 'Glutes', 'Calves', 'Abs'];
List<String> fullBodyMuscles = ['Chest', 'Back', 'Shoulders', 'Biceps', 'Triceps', 'Quadriceps', 'Hamstrings', 'Glutes', 'Calves', 'Abs'];
List<String> pushMuscles = ['Chest', 'Shoulders', 'Triceps'];
List<String> pullMuscles = ['Back', 'Biceps', 'Abs', 'Forearms'];
List<String> legsMuscles = ['Quadriceps', 'Hamstrings', 'Glutes', 'Calves'];

Map<String, List<String>> muscleGroups = {
  'Upper A': upperMuscles,
  'Upper B': upperMuscles,
  'Lower A': lowerMuscles,
  'Lower B': lowerMuscles,
  'Full Body A': fullBodyMuscles,
  'Full Body B': fullBodyMuscles,
  'Push A': pushMuscles,
  'Push B': pushMuscles,
  'Pull A': pullMuscles,
  'Pull B': pullMuscles,
  'Legs A': legsMuscles,
  'Legs B': legsMuscles,
};
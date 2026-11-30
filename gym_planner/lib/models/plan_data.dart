Map<String, String> repsByGoal = {
  'Build Muscle': '3-4 sets of 8-12 reps',
  'Get Stronger': '4-5 sets of 4-6 reps',
  'Stay Fit': '3-4 sets of 12-15 reps',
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


Map<String, String> muscleDescriptions = {
  'Chest': 'Pushes the arms forward and across the body.',
  'Back': 'Pulls the arms down and back, and supports your posture.',
  'Shoulders': 'Lifts the arms up and out to the side.',
  'Biceps': 'Bends the elbow.',
  'Triceps': 'Straightens the elbow.',
  'Quadriceps': 'Straightens the knee.',
  'Hamstrings': 'Bends the knee and extends the hip.',
  'Glutes': 'Extends the hip and powers standing up and climbing.',
  'Calves': 'Points the foot and pushes you off the ground.',
  'Abs': 'Braces and bends the trunk, and protects the lower back.',
  'Forearms': 'Controls the grip and the wrist.',
};


Map<String, String> exampleExercises = {
  'Chest': 'Dumbbell bench press',
  'Back': 'Lat pulldown',
  'Shoulders': 'Overhead dumbbell press',
  'Biceps': 'Dumbbell curl',
  'Triceps': 'Cable pushdown',
  'Quadriceps': 'Goblet squat',
  'Hamstrings': 'Romanian deadlift',
  'Glutes': 'Hip thrust',
  'Calves': 'Standing calf raise',
  'Abs': 'Plank',
  'Forearms': "Farmer's carry",
};

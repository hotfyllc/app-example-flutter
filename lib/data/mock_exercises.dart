import '../domain/exercise.dart';
import '../domain/goal.dart';

const Map<Goal, List<Exercise>> mockExercises = {
  Goal.cut: [
    Exercise(id: 'c1', name: 'Jump Rope', meta: '3 × 60 sec', points: 15),
    Exercise(id: 'c2', name: 'Burpees', meta: '4 × 12 reps', points: 20),
    Exercise(id: 'c3', name: 'Mountain Climbers', meta: '3 × 40 reps', points: 15),
    Exercise(id: 'c4', name: 'Kettlebell Swings', meta: '4 × 15 reps', points: 20),
    Exercise(id: 'c5', name: 'Incline Run', meta: '20 min', points: 25),
    Exercise(id: 'c6', name: 'Plank Hold', meta: '3 × 45 sec', points: 10),
  ],
  Goal.build: [
    Exercise(id: 'b1', name: 'Barbell Bench Press', meta: '4 × 8 reps', points: 25),
    Exercise(id: 'b2', name: 'Deadlift', meta: '4 × 6 reps', points: 30),
    Exercise(id: 'b3', name: 'Pull-Ups', meta: '4 × 10 reps', points: 20),
    Exercise(id: 'b4', name: 'Back Squat', meta: '4 × 8 reps', points: 25),
    Exercise(id: 'b5', name: 'Overhead Press', meta: '3 × 10 reps', points: 15),
    Exercise(id: 'b6', name: 'Barbell Row', meta: '4 × 10 reps', points: 20),
  ],
  Goal.maintain: [
    Exercise(id: 'm1', name: 'Brisk Walk', meta: '25 min', points: 15),
    Exercise(id: 'm2', name: 'Bodyweight Squats', meta: '3 × 15 reps', points: 10),
    Exercise(id: 'm3', name: 'Push-Ups', meta: '3 × 12 reps', points: 10),
    Exercise(id: 'm4', name: 'Yoga Flow', meta: '15 min', points: 15),
    Exercise(id: 'm5', name: 'Glute Bridge', meta: '3 × 15 reps', points: 10),
    Exercise(id: 'm6', name: 'Mobility & Stretch', meta: '10 min', points: 10),
  ],
};

List<Exercise> exercisesForGoal(Goal goal) => mockExercises[goal] ?? const [];
